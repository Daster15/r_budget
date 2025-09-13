class ChangeProjectModuleName < BUDGET_PLUGIN_MIGRATION_CLASS
  def self.up
    EnabledModule.where(name: 'budget_module').update_all(name: 'budget')
  end
  
  def self.down
    EnabledModule.where(name: 'budget').update_all(name: 'budget_module')
  end
end
