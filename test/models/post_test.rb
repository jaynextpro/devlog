require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "visible excludes drafts" do
    assert_includes Post.visible, posts(:published)
    assert_not_includes Post.visible, posts(:draft)
  end

  test "publishing stamps published_at" do
    post = posts(:draft)
    post.published!
    assert_not_nil post.reload.published_at
  end

  test "tag_list round-trips and normalizes" do
    post = posts(:draft)
    post.update!(tag_list: "Rails,  hotwire, rails")
    assert_equal %w[hotwire rails], post.tags.map(&:name).sort
  end

  test "rejects a non-video file as video" do
    post = posts(:draft)
    post.video.attach(io: StringIO.new("hello"), filename: "notes.txt", content_type: "text/plain")
    assert_not post.valid?
    assert_includes post.errors[:video], "must be MP4, WebM or MOV"
  end
end
