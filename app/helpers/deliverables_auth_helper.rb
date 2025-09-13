module DeliverablesAuthHelper

    def authorize_budget(params={})
        case params[:action].to_sym
        when :index
            auth = User.current.allowed_to?(:view_budget, nil, :global => true) || User.current.allowed_to?(:manage_budget, nil, :global => true)
        when :issues
            auth = User.current.allowed_to?(:view_budget, nil, :global => true) || User.current.allowed_to?(:manage_budget, nil, :global => true)
        when :show
            auth = User.current.allowed_to?(:view_budget, nil, :global => true) || User.current.allowed_to?(:manage_budget, nil, :global => true)
        when :new 
            auth = User.current.allowed_to?(:manage_budget, nil, :global => true)
        when :edit 
            auth = User.current.allowed_to?(:manage_budget, nil, :global => true)
        when :create 
            auth = User.current.allowed_to?(:manage_budget, nil, :global => true)
        when :update
            auth = User.current.allowed_to?(:manage_budget, nil, :global => true)
        when :destroy 
            auth = User.current.allowed_to?(:manage_budget, nil, :global => true)
        when :preview 
            auth = User.current.allowed_to?(:manage_budget, nil, :global => true)
        when :bulk_assign_issues
            auth = User.current.allowed_to?(:manage_budget, nil, :global => true)
        end
        puts "authorize_budget return =#{auth}"
        return auth
    end

end