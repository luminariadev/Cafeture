require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "valid user with email and password" do
    user = User.new(name: "Test User", email: "test@example.com", password: "password123", role: :cashier)
    assert user.valid?
    assert user.cashier?
  end

  test "admin role check" do
    user = User.new(name: "Admin User", email: "admin_test@example.com", password: "password123", role: :admin)
    assert user.admin?
  end
end
