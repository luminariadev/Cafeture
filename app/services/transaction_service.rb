class TransactionService
  Result = Struct.new(:success, :transaction, :error, keyword_init: true) do
    def success?
      success
    end
  end

  def initialize(user:, payment_method:, items:)
    @user = user
    @payment_method = payment_method
    @items = normalize_items(items)
  end

  def call
    return failure("Choose at least one product.") if @items.empty?

    transaction = nil

    ActiveRecord::Base.transaction do
      products = Product.lock.where(id: @items.keys).index_by(&:id)
      validate_stock!(products)

      transaction = Transaction.create!(
        user: @user,
        payment_method: @payment_method,
        transaction_date: Time.zone.now,
        total_price: 0
      )

      total = create_items!(transaction, products)
      transaction.update!(total_price: total)
    end

    Result.new(success: true, transaction: transaction)
  rescue ActiveRecord::RecordInvalid, ArgumentError => error
    failure(error.message)
  end

  private

  def normalize_items(raw_items)
    raw_items.values.each_with_object({}) do |item, result|
      product_id = item[:product_id].to_i
      quantity = item[:quantity].to_i
      result[product_id] = quantity if product_id.positive? && quantity.positive?
    end
  end

  def validate_stock!(products)
    @items.each do |product_id, quantity|
      product = products[product_id]
      raise ArgumentError, "Product not found." unless product
      raise ArgumentError, "#{product.name} only has #{product.stock} left." if product.stock < quantity
    end
  end

  def create_items!(transaction, products)
    @items.sum do |product_id, quantity|
      product = products.fetch(product_id)
      subtotal = product.price * quantity

      transaction.transaction_items.create!(
        product: product,
        quantity: quantity,
        subtotal: subtotal
      )

      product.update!(stock: product.stock - quantity)
      subtotal
    end
  end

  def failure(message)
    Result.new(success: false, error: message)
  end
end
