class Category < ApplicationRecord
  NAMES = %w[coffee non-coffee snack dessert].freeze

  has_many :products, dependent: :restrict_with_error

  validates :name, presence: true, inclusion: { in: NAMES }, uniqueness: true
end

