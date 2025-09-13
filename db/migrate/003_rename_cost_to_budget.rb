class RenameCostToBudget < BUDGET_PLUGIN_MIGRATION_CLASS
  def self.up
    add_column :deliverables, :budget, :decimal, precision: 15, scale: 2 unless column_exists? :deliverables, :budget
    remove_column :deliverables, :cost if column_exists? :deliverables, :cost
  end

  def self.down
    add_column :deliverables, :cost, :decimal, precision: 15, scale: 2
    remove_column :deliverables, :budget
  end
end
