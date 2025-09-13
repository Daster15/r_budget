
  module RedmineBudget::Patches::TimeBudgetModelPatch
    def self.included(base)
      base.class_eval do
        validate :check_closed_deliveralbe, if: -> { issue&.id.present? }
      end
      base.send(:include, InstanceMethods)
    end

    module InstanceMethods

      def check_closed_deliveralbe

         check_deliverable(issue.id) ? true : errors.add(:base, l(:timesheet_on_delivery_blocked))
      end

      def check_deliverable(id)
        puts "DANE: #{id}"
        cv = CustomValue.where(customized_type: "Issue", customized_id: id).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
        if cv.nil?
          false
        else
          value = cv.value.to_i
          status_id = Deliverable.where(id: value).pluck(:status_id).first
          statuses = DeliverableStatus.where(id: status_id, ).pluck(:is_closed, :is_time_log_closed).first
          if statuses.nil?
            true
          else
           test = statuses.include?(false)
           if !test
            false
           else
            true
           end
          end

        end
      end
    end
  end

TimeEntry.send(:include, RedmineBudget::Patches::TimeBudgetModelPatch)