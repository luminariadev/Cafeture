require "test_helper"

class TransactionServiceTest < ActiveSupport::TestCase
  def setup
    @category = Category.create!(name: "coffee")
    @product = Product.create!(name: "Espresso", price: 15000, stock: 10, category: @category)
    @user = User.create!(name: "Cashier", email: "cashier_service_test@cafeture.test", password: "password123", role: :cashier)
  end

  test "successful transaction reduces product stock" do
    service = TransactionService.new(
      user: @user,
      payment_method: :cash,
      items: { "0" => { product_id: @product.id, quantity: 2 } }
    )

    result = service.call
    assert result.success?
    assert_equal 30000, result.transaction.total_price
    assert_equal 8, @product.reload.stock
  end

  test "fails when purchasing more than available stock" do
    service = TransactionService.new(
      user: @user,
      payment_method: :cash,
      items: { "0" => { product_id: @product.id, quantity: 999 } }
    )

    result = service.call
    assert_not result.success?
    assert_equal 10, @product.reload.stock
  end

  test "fails with empty items" do
    service = TransactionService.new(
      user: @user,
      payment_method: :cash,
      items: {}
    )

    result = service.call
    assert_not result.success?
    assert_equal "Choose at least one product.", result.error
  end
end
