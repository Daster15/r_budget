module RedmineBudget::Patches::SpentTimeControllerPatch
  def self.included(base)
    base.class_eval do
      before_action :get_params_destroy, :only => [:destroy_entry]
    end
    base.send(:include, InstanceMethods)
  end

  module InstanceMethods

    def get_params_destroy
      issue_id = TimeEntry.where(id: params[:id]).pluck(:issue_id).first
      cv = CustomValue.where(customized_type: "Issue", customized_id: issue_id).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
      if cv.nil?
        true
      else
        value = cv.value.to_i
        status_id = Deliverable.where(id: value).pluck(:status_id).first
        statuses = DeliverableStatus.where(id: status_id, ).pluck(:is_closed, :is_time_log_closed).first
        test = statuses.include?(false)
        if !test
          render :js => "alert('Delete action is forbidden for this issue')"
        else
          true
        end
      end
    end

  end
end

SpentTimeController.send(:include, RedmineBudget::Patches::SpentTimeControllerPatch)