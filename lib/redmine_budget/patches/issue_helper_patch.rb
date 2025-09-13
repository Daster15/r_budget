
require_dependency 'application_helper'

module RedmineBudget::Patches::IssueHelperPatch
      def self.included(base) # :nodoc:
        base.send(:include, InstanceMethods)
        base.class_eval do
          alias_method :delivery_field, :format_object
          alias_method :format_object, :delivery_field
        end
      end

      module InstanceMethods
        def delivery_field(id)
          cv = CustomValue.where(customized_type: "Issue", customized_id: id).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
          value = cv.value.to_i
          status_id = Deliverable.where(id: value).pluck(:status_id).first
          statuses = DeliverableStatus.where(id: status_id).pluck(:is_closed, :is_select_closed).first
          field_active = statuses.include?(false)
          if field_active
            false
          else
            true
          end
        end

        def link
          link_to nil, "http://example.com"
        end

      end
end

#unless ApplicationHelper.included_modules.include?(RedmineBudget::Patches::IssueHelperPatch)
  ApplicationHelper.send(:include, RedmineBudget::Patches::IssueHelperPatch)
#end