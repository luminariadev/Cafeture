class Transaction < ApplicationRecord
  enum :payment_method, { cash: 0, qris: 1 }

  belongs_to :user, optional: true
  has_many :transaction_items, foreign_key: :transaction_id, inverse_of: :sale, dependent: :destroy
  has_many :products, through: :transaction_items

  validates :total_price, numericality: { greater_than_or_equal_to: 0 }
  validates :transaction_date, presence: true

  scope :today, -> { where(transaction_date: Time.zone.today.all_day) }
  scope :recent, -> { order(transaction_date: :desc, created_at: :desc) }
  scope :between_dates, ->(start_date, end_date) { where(transaction_date: start_date.beginning_of_day..end_date.end_of_day) }
end
