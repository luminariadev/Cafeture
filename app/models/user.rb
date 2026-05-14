class User < ApplicationRecord
  devise :database_authenticatable, :rememberable, :validatable

  enum :role, { cashier: 0, admin: 1 }, default: :cashier

  has_many :transactions, dependent: :nullify

  validates :name, presence: true
end

