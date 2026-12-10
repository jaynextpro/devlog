require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "fixtures are valid" do
    User.all.each { |record| assert record.valid?, record.errors.full_messages.to_sentence }
  end
end
