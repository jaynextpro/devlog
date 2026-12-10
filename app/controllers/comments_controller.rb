class CommentsController < ApplicationController
  before_action :set_post

  def create
    @comment = @post.comments.new(comment_params.merge(user: Current.user))
    if @comment.save
      redirect_to @post, notice: "Comment added."
    else
      redirect_to @post, alert: @comment.errors.full_messages.to_sentence
    end
  end

  def destroy
    Current.user.comments.where(post: @post).find(params[:id]).destroy!
    redirect_to @post, notice: "Comment deleted.", status: :see_other
  end

  private

  def set_post
    @post = Post.visible.find(params[:post_id])
  end

  def comment_params
    params.expect(comment: [ :body ])
  end
end
