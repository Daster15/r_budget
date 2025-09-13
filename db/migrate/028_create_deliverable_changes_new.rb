class CreateDeliverableChangesNew < BUDGET_PLUGIN_MIGRATION_CLASS

  def self.up
    # unless table_exists? :deliverable_changes
      create_table :deliverable_changes do |t|
        t.integer :deliverable_id
        t.integer :user_id
        t.text :history
        t.timestamps
      end
    # end
  end

  def self.down
    drop_table :deliverable_changes
  end

end

