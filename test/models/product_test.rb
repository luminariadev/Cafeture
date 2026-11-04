require "test_helper"

class ProductTest < ActiveSupport::TestCase
  def setup
    @category = Category.create!(name: "coffee")
  end

  test "valid product creation" do
    product = Product.new(name: "Americano", price: 20000, stock: 10, category: @category)
    assert product.valid?
  end

  test "requires name" do
    product = Product.new(price: 20000, stock: 10, category: @category)
    assert_not product.valid?
    assert_includes product.errors[:name], "can't be blank"
  end

  test "requires non-negative price" do
    product = Product.new(name: "Americano", price: -100, stock: 10, category: @category)
    assert_not product.valid?
  end

  test "detects low stock" do
    product = Product.new(name: "Americano", price: 20000, stock: 3, category: @category)
    assert product.low_stock?
  end
end
