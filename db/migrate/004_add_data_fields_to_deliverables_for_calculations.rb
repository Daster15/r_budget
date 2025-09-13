class AddDataFieldsToDeliverablesForCalculations < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    add_column :deliverables, :overhead, :decimal, precision: 15, :scale => 2 unless column_exists? :deliverables, :overhead
    add_column :deliverables, :materials, :decimal, precision: 15, :scale => 2 unless column_exists? :deliverables, :materials
    add_column :deliverables, :profit, :decimal, precision: 15, :scale => 2 unless column_exists? :deliverables, :profit
    add_column :deliverables, :cost_per_hour, :decimal, precision: 15, :scale => 2 unless column_exists? :deliverables, :cost_per_hour
    add_column :deliverables, :total_hours, :decimal, precision: 15, :scale => 2 unless column_exists? :deliverables, :total_hours
    add_column :deliverables, :fixed_cost, :decimal, precision: 15, scale: 2 unless column_exists? :deliverables, :fixed_cost
  end
end
