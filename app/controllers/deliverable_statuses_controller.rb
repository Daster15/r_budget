class DeliverableStatusesController < ApplicationController
  layout 'admin'

  if Rails::VERSION::MAJOR >= 5
    before_action :require_admin
    before_action :find_deliverable_status, only: [:edit, :update, :destroy]
  else
    before_filter :require_admin
    before_filter :find_deliverable_status, only: [:edit, :update, :destroy]
  end

  def index
    @deliverable_statuses = DeliverableStatus.sorted
  end

  def new
    @deliverable_status = DeliverableStatus.new
  end

  def edit
  end

  def update
    @deliverable_status.update_attributes(deliverable_status_params)
    if @deliverable_status.save
      respond_to do |format|
        format.html {
          flash[:notice] = l(:notice_successful_update)
          redirect_to edit_deliverable_status_path(@deliverable_status)
        }
        format.js { head 200 }
      end
    else
      respond_to do |format|
        format.html { render :action => 'edit' }
        format.js { head 422 }
      end
    end
  end

  def create
    @deliverable_status = DeliverableStatus.new(deliverable_status_params)

    if @deliverable_status.save
      flash[:notice] = l(:notice_successful_create)
      redirect_to deliverable_statuses_path
    else
      render action: 'new'
    end
  end

  def destroy
    @deliverable_status.destroy

    redirect_to deliverable_statuses_path
  end

  private

  def deliverable_status_params
    if defined?(ActionController::Parameters)
      params.require(:deliverable_status).permit!
    else
      params[:deliverable_status]
    end
  end

  def find_deliverable_status
    @deliverable_status = DeliverableStatus.find(params[:id])
  end
end
