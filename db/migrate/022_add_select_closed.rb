class AddSelectClosed < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    add_column :deliverable_statuses, :is_select_closed, :boolean, null: false, default: false
  end
end
