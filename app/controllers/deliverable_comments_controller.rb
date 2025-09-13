class DeliverableCommentsController < ApplicationController
  before_action :set_comment, only: %i[ show edit update destroy ]

  # GET /comments or /comments.json
  def index
    @comments = DeliverableComment.all
  end

  # GET /comments/1 or /comments/1.json
  def show
  end

  # GET /comments/new
  def new
    params.each do |key,value|
      Rails.logger.warn "PPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPCOMMENTS #{key}: #{value}"
    end

    @comment = DeliverableComment.new
    @comment.deliverable_id = params[:deliverable_id]
    @comment.text = params[:text]
    @comment.user_id = params[:user_id]
    respond_to do |format|
      if @comment.save
        format.html { redirect_to request.referrer, notice: "Comment was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  # GET /comments/1/edit
  def edit
  end

  # POST /comments or /comments.json
  def create
    params.each do |key,value|
      Rails.logger.warn "PPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPCOMMENTS #{key}: #{value}"
    end
    @comment = DeliverableComment.new
    @comment.deliverable_id = params[:deliverable_comment][:deliverable_id]
    @comment.text = params[:deliverable_comment][:text]
    @comment.user_id = params[:deliverable_comment][:user_id]
    respond_to do |format|
      if @comment.save
        format.html { redirect_to request.referrer, notice: "Comment was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def save_comment
    params.each do |key,value|
      Rails.logger.warn "PPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPCOMMENTS #{key}: #{value}"
    end
    @comment = DeliverableComment.new
    @comment.deliverable_id = params[:deliverable_comment][:deliverable_id]
    @comment.text = params[:deliverable_comment][:text]
    @comment.user_id = params[:deliverable_comment][:user_id]
    respond_to do |format|
      if @comment.save
        format.html { redirect_to request.referrer, notice: "Comment was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def comment_popup
    @deliverable_id = params[:deliverable_id]
    @user_id = params[:user_id]
    respond_to do |format|
      format.js {}
    end
  end

  # PATCH/PUT /comments/1 or /comments/1.json
  def update
    respond_to do |format|
      if @comment.update(comment_params)
        format.html { redirect_to request.referrer, notice: "Comment was successfully updated." }
        format.json { render :show, status: :ok, location: @comment }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @comment.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /comments/1 or /comments/1.json

  def remove_comment
    @comment = DeliverableComment.find(params[:comment_id])
    @comment.destroy
    respond_to do |format|
      format.js {render inline: "location.reload();" }
    end
  end

  def destroy
    @comment.destroy
    respond_to do |format|
      format.html { redirect_to request.referrer, notice: "Comment was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
  # Use callbacks to share common setup or constraints between actions.
  def set_comment
    @comment = DeliverableComment.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def comment_params
    #permit(:deliverable_id, :text)
  end
end
