require_dependency 'user'
require_dependency 'member'

class RemoveRateFromMembers < BUDGET_PLUGIN_MIGRATION_CLASS
  def self.up
    remove_column :members, :rate if column_exists? :members, :rate
  end

  def self.down
    add_column :members, :rate, :decimal, :precision => 15, :scale => 2 unless column_exists? :members, :rate
  end
end
