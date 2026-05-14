class TransactionItem < ApplicationRecord
  belongs_to :sale, class_name: "Transaction", foreign_key: :transaction_id, inverse_of: :transaction_items
  belongs_to :product

  validates :quantity, numericality: { only_integer: true, greater_than: 0 }
  validates :subtotal, numericality: { greater_than_or_equal_to: 0 }
end
