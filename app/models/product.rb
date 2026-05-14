class Product < ApplicationRecord
  belongs_to :category
  has_many :transaction_items, dependent: :restrict_with_error
  has_many :transactions, through: :transaction_items, source: :sale
  has_one_attached :image

  validates :name, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
  validates :stock, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  scope :available, -> { where("stock > 0") }
  scope :low_stock, -> { where("stock <= ?", 5) }

  def low_stock?
    stock <= 5
  end
end
