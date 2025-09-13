module RedmineBudget
    module Patches
        module IssuePatch
            

  def self.included(base)
    base.send(:include, InstanceMethods)
    

    base.class_eval do
      alias_method :read_only_attribute_names_without_deliverable, :read_only_attribute_names
      alias_method :read_only_attribute_names, :read_only_attribute_names_with_deliverable

      def test
        dev = Deliverable.where(id: self.id).map{|m| m.budget - m.profit }
        dev[0]
      end

      def issue_deliverable_id
        CustomValue.where(customized_type: "Issue", customized_id: self.id).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).pluck(:value).first
      end

    end
  end

  def read_only_attribute_names_with_deliverable(*args)
  unless @__budget_readonly_cfs
    if User.current.allowed_to?(:set_deliverable, project)
      @__budget_readonly_cfs = []
    else
      @__budget_readonly_cfs = RedmineBudget.cf_ids.map(&:to_s)
    end
  end

  read_only_attribute_names_without_deliverable(*args).concat(@__budget_readonly_cfs)
    end

  module InstanceMethods
    def deliverable_subject
      deliverable.try :subject
    end

    def deliverable
      cf_id = RedmineBudget.cf_id
      deliverable_id = custom_field_value(cf_id)

      if cf_id and deliverable_id
        Deliverable.find_by_id
      end
    end

    def deliverable=(deliverable)
      return if RedmineBudget.cf_id.nil?

      self.custom_field_values = {
        RedmineBudget.cf_id.to_s => deliverable.id
      }
    end


    def get_params()
      issue = @issue
      cv = CustomValue.where(customized_type: "Issue", customized_id: issue.id).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
      statusID = Deliverable.where(id: cv.value.to_i).pluck(:status_id).first
      statusName = Deliverable.where(id: cv.value.to_i).pluck(:subject).first
      test = DeliverableStatus.where(id: statusID).pluck(:is_closed).first
      if test
        respond_to do |format|
          format.html do
            flash[:error] = l(:time_entry_on_delivery_blocked,:budget =>statusName)
            redirect_to :back
          end
        end
        false
      else
        true
      end
    end

  end
end
end
end

Issue.send(:include, RedmineBudget::Patches::IssuePatch) unless Issue.included_modules.include? RedmineBudget::Patches::IssuePatch