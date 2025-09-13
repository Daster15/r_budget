module RedmineBudget
  module Patches
    module IssueQueryPatch
      def self.included(base) # :nodoc:
         base.send(:include, InstanceMethods)
          base.class_eval do
            self.available_columns << QueryColumn.new(:issue_deliverable_id, :caption =>  :deli_id) unless self.available_columns.detect{ |c| c.name == :deliverable_id }
          end
      end

      module InstanceMethods

      end

    end
  end
end

## Add module to IssueQueryPatch
#IssueQuery.send(:include, IssueQueryPatch)
