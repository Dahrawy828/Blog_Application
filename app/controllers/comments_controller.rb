class CommentsController < ApplicationController
  before_action :set_post
  before_action :set_comment, only: %i[edit update]
  before_action :authorize_edit, only: %i[edit update]

  def new
    @comment = Comment.new
  end

  def create
    @comment = @post.comments.create(comment_params)
    @comment.user = Current.user

    if @comment.save
      flash[:notice] = "Comment has been created"
      redirect_to post_path(@post)
    else
      flash[:alert] = "Comment has not been created"
      redirect_to post_path(@post)
    end
  end

  def destroy
    @comment = @post.comments.find(params[:id])
    @comment.destroy
    redirect_to post_path(@post)
  end

  def edit
  end

  def update
    @comment = @post.comments.find(params[:id])
    respond_to do |format|
      if @comment.update(comment_params)
        format.html { redirect_to post_url(@post), notice: "Comment has been updated" }
      else
        format.html { redirect_to post_url(@post), alert: "Comment was not updated" }
      end
    end
  end

  private
  def set_post
    begin
      @post = Post.find(params[:post_id])
    rescue ActiveRecord::RecordNotFound => e
      redirect_to posts_path
    end
  end

  def set_comment
      begin
        @comment = Comment.find(params.expect(:id))
      rescue ActiveRecord::RecordNotFound => e
        redirect_to posts_path
      end
    end

  def comment_params
    params.require(:comment).permit(:body)
  end

  def authorize_edit
      if Current.user != @comment.user
        redirect_to posts_path, notice: "Cannot edit except your comments"
      end
    end
end
