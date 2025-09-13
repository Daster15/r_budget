class AddAuthorToDeliverable < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    add_column :deliverables, :user_id, :integer
  end
end