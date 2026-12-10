class LikesController < ApplicationController
  before_action :set_post

  def create
    @post.likes.find_or_create_by!(user: Current.user)
    redirect_to @post
  end

  def destroy
    @post.likes.where(user: Current.user).destroy_all
    redirect_to @post, status: :see_other
  end

  private

  def set_post
    @post = Post.visible.find(params[:post_id])
  end
end
