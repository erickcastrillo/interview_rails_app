require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "should be valid with a name" do
    user = User.new(name: "Test User")
    assert user.valid?
  end

  test "should be invalid without a name" do
    user = User.new
    assert_not user.valid?
  end

  test "should be invalid if reason_for_cool is No Idea" do
    user = User.new(name: "Test User", is_cool: true, reason_for_cool: "No Idea")
    assert_not user.valid?
  end
end
