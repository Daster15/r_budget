module RedmineBudget::Patches::IssueControllerPatch
    def self.included(base)
      base.class_eval do
        before_action :get_params, :only => [:edit, :update, :destroy]
        before_action :get_params_destroy, :only => [:destroy]
        before_action :get_params_bulk, :only => [:bulk_edit, :bulk_update]
      end
      base.send(:include, InstanceMethods)
    end

    module InstanceMethods

      def get_params_destroy()
        puts "AKCJADESTROY ----------------------------------------------AAAAA"
        params.each do |key,value|
          Rails.logger.warn "ParamDESTROY #{key}: #{value}"
        end
        cv = CustomValue.where(customized_type: "Issue", customized_id: params[:id]).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
        if cv.nil?
          true
        else
          value = cv.value.to_i
          status_id = Deliverable.where(id: value).pluck(:status_id).first
          status_name = Deliverable.where(id: value).pluck(:subject).first

          puts "AKCJADESTROY status_name----------------------------------------------#{status_name} #{status_id}"

          statuses = DeliverableStatus.where(id: status_id, ).pluck(:is_closed, :is_time_log_closed).first
          test = statuses.include?(false)
          puts "AKCJA ----------------------------------------------#{test}"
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


      def get_params()
        puts "AKCJAUPDATE ----------------------------------------------AAAAA"
        cv = CustomValue.where(customized_type: "Issue", customized_id: params[:issue_id]).includes(:custom_field).where(custom_fields: {type: 'IssueCustomField', name: 'Deliverable'}).first
        if cv.nil?
          true
        else
        value = cv.value.to_i
        status_id = Deliverable.where(id: value).pluck(:status_id).first
        status_name = Deliverable.where(id: value).pluck(:subject).first
        statuses = DeliverableStatus.where(id: status_id, ).pluck(:is_closed, :is_time_log_closed).first
        test = statuses.include?(false)
        puts "AKCJA ----------------------------------------------#{test}"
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
    end

end

IssuesController.send(:include, RedmineBudget::Patches::IssueControllerPatch)