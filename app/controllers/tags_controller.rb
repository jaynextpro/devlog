class TagsController < ApplicationController
  allow_unauthenticated_access

  def show
    @tag = Tag.find_by!(name: params[:name])
    @posts = @tag.posts.visible.newest_first.includes(:user, :tags).with_attached_cover
    render "posts/index"
  end
end
