require "test_helper"

class CommentTest < ActiveSupport::TestCase
  test "fixtures are valid" do
    Comment.all.each { |record| assert record.valid?, record.errors.full_messages.to_sentence }
  end
end
