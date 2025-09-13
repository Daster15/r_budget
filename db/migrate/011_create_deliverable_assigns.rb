class CreateDeliverableAssigns < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    unless table_exists? :deliverable_assigns
      create_table :deliverable_assigns do |t|
        t.column :deliverable_id, :integer
        t.column :user_id, :integer
        t.column :activity_id, :integer
        t.column :hours, :float
      end
      add_index :deliverable_assigns, [:deliverable_id]
      add_index :deliverable_assigns, [:user_id]
    end
  end
end
