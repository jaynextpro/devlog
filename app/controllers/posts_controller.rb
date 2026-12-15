class PostsController < ApplicationController
  allow_unauthenticated_access only: %i[index show]
  before_action :resume_session, only: %i[index show]
  before_action :set_post, only: :show
  before_action :set_own_post, only: %i[edit update destroy]

  # Phase 0 exercise: this action only answers HTML today.
  # Your job is to make GET /posts.json return the published posts.
  def index
    sleep(6)

    @posts = Post.visible
                  .newest_first
                  .includes(:user, :tags)
                  .with_attached_cover
    
    respond_to do |format|
      format.html
      format.json {render json: @posts }
    end
  end

  def show
    respond_to do |format|
      format.html
      format.json { render json: @post }
    end
  end

  def new
    @post = Current.user.posts.new
  end

  def create
    @post = Current.user.posts.new(post_params)
    if @post.save
      redirect_to @post, notice: "Post created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to @post, notice: "Post updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy!
    redirect_to posts_path, notice: "Post deleted.", status: :see_other
  end

  private

  def set_post
    scope = Post.visible
    scope = Post.where(id: Post.visible).or(Post.where(user: Current.user)) if authenticated?
    @post = scope.find(params[:id])
  end

  def set_own_post
    @post = Current.user.posts.find(params[:id])
  end

  def post_params
    params.expect(post: %i[title body status tag_list cover video])
  end
end
