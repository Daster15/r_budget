class AddProtectedFieldsToDeliverableStatuses < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    add_column :deliverable_statuses, :protected_fields, :text unless column_exists? :deliverable_statuses, :protected_fields
  end
end
