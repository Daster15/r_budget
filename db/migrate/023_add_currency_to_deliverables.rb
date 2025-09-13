class AddCurrencyToDeliverables < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    add_column :deliverables, :currency, :string, :default => "PLN"
  end
end
