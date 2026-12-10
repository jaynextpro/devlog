require "test_helper"

class TaggingTest < ActiveSupport::TestCase
  test "fixtures are valid" do
    Tagging.all.each { |record| assert record.valid?, record.errors.full_messages.to_sentence }
  end
end
