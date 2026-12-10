require "test_helper"

class LikeTest < ActiveSupport::TestCase
  test "fixtures are valid" do
    Like.all.each { |record| assert record.valid?, record.errors.full_messages.to_sentence }
  end
end
