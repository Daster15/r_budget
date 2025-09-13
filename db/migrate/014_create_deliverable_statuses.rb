class CreateDeliverableStatuses < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    unless table_exists? :deliverable_statuses
      create_table :deliverable_statuses do |t|
        t.column :name, :string, null: false
        t.column :position, :integer, default: 1
        t.column :is_default, :boolean, null: false, default: false
        t.column :is_closed, :boolean, null: false, default: false
        t.column :is_protected, :boolean, null: false, default: false
      end
    end

    add_column :deliverables, :status_id, :integer unless column_exists? :deliverables, :status_id
  end
end
