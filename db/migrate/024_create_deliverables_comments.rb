class CreateDeliverablesComments < BUDGET_PLUGIN_MIGRATION_CLASS
  def change
    create_table :deliverable_comments do |t|
      t.integer :deliverable_id
      t.integer :user_id
      t.text :text
      t.timestamps
    end
  end
end

