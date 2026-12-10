require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  test "index is public and hides drafts" do
    get posts_url
    assert_response :success
    assert_match "Turbo Frames vs. Streams", response.body
    assert_no_match "Work in progress", response.body
  end

  test "show hides other people's drafts" do
    get post_url(posts(:draft))
    assert_response :not_found
  end

  test "owner sees own draft" do
    sign_in_as users(:one)
    get post_url(posts(:draft))
    assert_response :success
  end

  test "create requires sign in" do
    post posts_url, params: { post: { title: "x" } }
    assert_redirected_to new_session_url
  end

  test "signed-in user creates a post with tags" do
    sign_in_as users(:one)
    assert_difference "Post.count" do
      post posts_url, params: { post: { title: "New", body: "Body", status: "published", tag_list: "js, rails" } }
    end
    assert_redirected_to post_url(Post.last)
    assert_equal %w[js rails], Post.last.tags.map(&:name).sort
  end

  test "cannot edit someone else's post" do
    sign_in_as users(:one)
    get edit_post_url(posts(:other_user))
    assert_response :not_found
  end
end
