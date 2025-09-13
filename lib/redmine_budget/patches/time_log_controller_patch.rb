module RedmineBudget::Patches::TimeLogControllerPatch
    def self.included(base)
      base.class_eval do
        before_action :check_deliverable_for_issue, :only => [:create]
        before_action :get_deliverable_params, :only => [:edit]
        before_action :get_deliverable_params_update, :only => [:update]
        before_action :get_params_bulk, :only => [:bulk_edit, :bulk_update]
        before_action :get_deliverable_params_new, :only => [:new]
        before_action :get_deliverable_params_destroy, :only => [:destroy]
      end
      base.send(:include, InstanceMethods)
    end

    module InstanceMethods

      def get_deliverable_params()
        puts "POLA ZAPISU -------------------------------!!!!! #{params[:action]} issueID #{params[:id]}"
        params.each do |key,value|
          Rails.logger.warn "Param #{key}: #{value}"
        end
        puts "POLA ZAPISU-------------------------------"
        issue = params[:id]
        #issue = params[:time_entry][:id]
        cv = CustomValue.where(customized_type: "Issue", customized_id: issue.to_i).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
        if cv.nil?
          puts "AREK custom_field is empty"
          true
        else
          value = cv.value.to_i
          puts "AREK custom_field jest w zaganieniu o wartości #{value}"
        status_id = Deliverable.where(id: value).pluck(:status_id).first
        status_name = Deliverable.where(id: value).pluck(:subject).first
        statuses = DeliverableStatus.where(id: status_id, ).pluck(:is_closed, :is_time_log_closed).first
          if statuses.nil?
            true
          else
        test = statuses.include?(false)
        if !test
          # lock time destroy on closed deliverables
          respond_to do |format|
            format.html do
              flash[:error] = l(:time_entry_on_delivery_blocked_edit,:budget =>status_name)

              redirect_to :back
            end
          end
          false
        else
          true
        end
        end
        end
      end

      def get_deliverable_params_update()
        puts "POLA ZAPISU -------------------------------UPDATE@@@@@@@@@@@@@@@@ #{params[:action]} issueID #{params[:id]}"
        params.each do |key,value|
          Rails.logger.warn "Param #{key}: #{value}"
        end
        puts "POLA ZAPISU-------------------------------"
        if params[:controller] == 'timelog'
          issue = params[:time_entry][:issue_id]
        else
          issue = params[:id]
        end

        cv = CustomValue.where(customized_type: "Issue", customized_id: issue.to_i).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
        if cv.nil?
          puts "AREK custom_field is empty"
          true
        else
          value = cv.value.to_i
          puts "AREK custom_field jest w zaganieniu o wartości #{value}"
          status_id = Deliverable.where(id: value).pluck(:status_id).first
          status_name = Deliverable.where(id: value).pluck(:subject).first
          statuses = DeliverableStatus.where(id: status_id).pluck(:is_closed, :is_time_log_closed).first
          puts "WYNIK SPRAWDZENIE UPDATE: #{statuses}"
          if statuses.nil?
            true
          else
            test = statuses.include?(false)
            if !test
              respond_to do |format|
                format.html do
                  flash[:error] = l(:time_entry_on_delivery_blocked,:budget =>status_name)
                  redirect_to :back
                end
              end
              false
            else
              true
            end
          end
        end
      end

      def get_params_bulk()
        errors_fields = []
        params[:ids].each do |n|
          cv = CustomValue.where(customized_type: "Issue", customized_id: n).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
          if cv.nil?
            true
          else
            value = cv.value.to_i
            status_id = Deliverable.where(id: value).pluck(:status_id).first
            status_name = Deliverable.where(id: value).pluck(:subject).first
            statuses = DeliverableStatus.where(id: status_id, ).pluck(:is_closed, :is_time_log_closed).first
            if statuses.nil?
              true
            else
              test = statuses.include?(false)
              if !test
                errors_fields << status_name
                false
              else
                true
              end
            end
          end
        end
        if errors_fields.length > 0
          respond_to do |format|
            format.html do
              flash[:error] = l(:time_entry_on_delivery_blocked,:budget =>errors_fields.to_s)
              redirect_to :back
            end
          end
        end
      end

      def get_deliverable_params_destroy
        if params[:controller] == 'issues'
          true
        else
          issue = issue_id_time_log(params[:id])
          cv = CustomValue.where(customized_type: "Issue", customized_id: issue.to_i).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
          if cv.nil?
            puts "custom_field is empty"
            true
          else
            value = cv.value.to_i
            status_id = Deliverable.where(id: value).pluck(:status_id).first
            status_name = Deliverable.where(id: value).pluck(:subject).first
            statuses = DeliverableStatus.where(id: status_id).pluck(:is_closed, :is_time_log_closed).first
            if statuses.nil?
              true
            else
              test = statuses.include?(false)
              if !test
                # lock time destroy on closed deliverables
                respond_to do |format|
                  format.html do
                    flash[:error] = l(:time_entry_on_delivery_blocked_delete,:budget =>status_name)
                    redirect_to :back
                  end
                end
                false
              else
                true
              end
            end
          end
        end
      end


      def get_deliverable_params_new
        puts "AREK_NOWE_ZAGANIENIE"
        puts "+++++++++++++++++++++++++++++++++++++++++++++++++++"
        puts "POLA"
        params.each do |key,value|
          Rails.logger.warn "Param #{key}: #{value}"
        end
        # puts "POLA - wpisna wartosc #{params[:time_entry][:issue_id]}"
        issue = params[:issue_id]
        cv = CustomValue.where(customized_type: "Issue", customized_id: issue.to_i).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
        if cv.nil?
          puts "custom_field is empty"
          true
        else

          value = cv.value.to_i
          puts "Jesli cv nie jest puste +++++++++++++++++++++++++++++++++++++++++++++++++++ #{value}"
          status_id = Deliverable.where(id: value).pluck(:status_id).first
          status_name = Deliverable.where(id: value).pluck(:subject).first
          statuses = DeliverableStatus.where(id: status_id).pluck(:is_closed, :is_time_log_closed).first
          puts "Jesli cv nie jest puste +++++++++++++++++++++++++++++++++++++++++++++++++++ #{value} -- #{status_id} #{status_name}-- #{statuses}"
          if statuses.nil?
            true
          else
          test = statuses.include?(false)
          if !test
            # lock time destroy on closed deliverables
            respond_to do |format|
              format.html do
                flash[:error] = l(:time_entry_on_delivery_blocked_edit,:budget =>status_name)
                redirect_to :back
              end
            end
            false
          else
            true
          end
          end
        end
      end

      def check_deliverable_for_issue
        puts "JEST CREATE"
        params.each do |key,value|
          Rails.logger.warn "Param #{key}: #{value}"
        end
        if params[:controller] == 'timelog'
          cv = CustomValue.where(customized_type: "Issue", customized_id: params[:time_entry][:issue_id]).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
          if cv.nil?
            true
          else
            get_deliverable_new_params
          end
        else
          true
        end
      end

      def get_deliverable_new_params
        if params[:time_entry][:issue_id].blank?
          true
        else
          issue = params[:time_entry][:issue_id]
          cv = CustomValue.where(customized_type: "Issue", customized_id: issue).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
          if cv.nil?
            true
          else
            value = cv.value.to_i
            status_id = Deliverable.where(id: value).pluck(:status_id).first
            status_name = Deliverable.where(id: value).pluck(:subject).first
            statuses = DeliverableStatus.where(id: status_id).pluck(:is_closed, :is_time_log_closed).first

            if statuses.nil?
              true
            else
            test = statuses.include?(false)
             if !test
            # lock time destroy on closed deliverables
              respond_to do |format|
               format.html do
                 flash[:error] = l(:time_entry_on_delivery_blocked,:budget =>status_name)
               redirect_to :back
              end
             end
             false
             else
              true
             end
            end
            end
          end
      end

      def issue_id_time_log(id)
        TimeEntry.where(id: id).pluck(:issue_id).first
      end

    end

  end

TimelogController.send(:include, RedmineBudget::Patches::TimeLogControllerPatch)