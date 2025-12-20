require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "user is valid with valid attributes" do
    user = User.new(
      name: "Іван",
      email: "ivan@test.com",
      password: "password123"
    )
    assert user.valid?
  end

  test "user is invalid without email" do
    user = User.new(name: "Іван", password: "password123")
    assert_not user.valid?
  end
end
