class AddDeliverableIdToIssues < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    add_column :issues, :deliverable_id, :integer unless column_exists? :issues, :deliverable_id
  end
end
