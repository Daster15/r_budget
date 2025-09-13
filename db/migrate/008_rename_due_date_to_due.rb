class RenameDueDateToDue < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    rename_column :deliverables, :due_date, :due if column_exists? :deliverables, :due_date
  end
end
