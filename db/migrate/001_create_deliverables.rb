class CreateDeliverables < BUDGET_PLUGIN_MIGRATION_CLASS
  def self.up
    unless table_exists? :deliverables
      create_table :deliverables do |t|
        t.column :subject, :string
        t.column :due_date, :date
        t.column :description, :text
        t.column :type, :string
        t.column :cost, :decimal, :precision => 15, :scale => 2
        t.column :project_manager_signoff, :boolean, :default => false
        t.column :client_signoff, :boolean, :default => false
      end
    end
  end

  def self.down
    drop_table :deliverables
  end
end
