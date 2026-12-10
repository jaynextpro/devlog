require "test_helper"

class TagTest < ActiveSupport::TestCase
  test "fixtures are valid" do
    Tag.all.each { |record| assert record.valid?, record.errors.full_messages.to_sentence }
  end
end
