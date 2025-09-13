class AddSpendTimeClosed < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    add_column :deliverable_statuses, :is_time_log_closed, :boolean, null: false, default: false
  end
end
