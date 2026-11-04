require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  test "valid category creation with allowed name" do
    category = Category.new(name: "coffee")
    assert category.valid?
  end

  test "rejects invalid category name" do
    category = Category.new(name: "invalid_category")
    assert_not category.valid?
    assert_includes category.errors[:name], "is not included in the list"
  end
end
