get '/deliverables', to: 'deliverables#index'

get '/deliverables/:copy_from/copy', to: 'deliverables#new', as: 'copy_deliverable'
get '/deliverables/context_menu', to: 'deliverables#context_menu', as: 'deliverable_menu'
post '/deliverables/calculator', to: 'deliverables#calculator', as: 'deliverable_calculator'
post '/deliverables/update_form', to: 'deliverables#update_form'
delete '/deliverables', controller: 'deliverables', action: 'destroy'
get 'deliverable_comments/comment_popup' => 'deliverable_comments#comment_popup'
get 'deliverable_comments/remove_comment' => 'deliverable_comments#remove_comment'


resources :deliverables, except: [:new, :create] do
  get 'auto_complete'
  get 'issues'
  post 'assign_issues'

  collection do
    match 'bulk_edit', :via => [:get, :post]
    post 'bulk_update'
  end

end

resources :projects do
  resources :deliverables, only: [:index, :new, :create, :update]
  get 'issues'
end

resources :deliverable_statuses
resources :deliverable_queries
resources :deliverable_comments
