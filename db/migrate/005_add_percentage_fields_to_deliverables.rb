class AddPercentageFieldsToDeliverables < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    add_column :deliverables, :overhead_percent, :integer unless column_exists? :deliverables, :overhead_percent
    add_column :deliverables, :materials_percent, :integer unless column_exists? :deliverables, :materials_percent
    add_column :deliverables, :profit_percent, :integer unless column_exists? :deliverables, :profit_percent
  end
end
