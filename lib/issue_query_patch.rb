require 'issue_query'
module IssueQueryPatch
  def self.included(base) # :nodoc:
    #base.extend(ClassMethods)
     base.send(:include, InstanceMethods)

    # Same as typing in the class
    base.class_eval do
      #unloadable # Send unloadable so it will not be unloaded in development
      #self.available_columns << QueryColumn.new(:deliverable_id, :caption =>  :deli_id) unless self.available_columns.detect{ |c| c.name == :deliverable_id }
      #self.available_columns << QueryColumn.new(:deliverable_id, :caption =>  :deli_id)
    end
  end

  module InstanceMethods

  end
end

## Add module to IssueQueryPatch
IssueQuery.send(:include, IssueQueryPatch)
