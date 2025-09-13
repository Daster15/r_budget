class AddProjectIdToDeliverables < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    add_column :deliverables, :project_id, :integer unless column_exists? :deliverables, :project_id
  end
end
