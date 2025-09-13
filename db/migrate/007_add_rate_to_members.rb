class AddRateToMembers < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    add_column :members, :rate, :decimal, precision: 15, scale: 2 unless column_exists? :members, :rate
  end
end
