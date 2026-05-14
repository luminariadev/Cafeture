class ReportsController < ApplicationController
  before_action :require_admin!

  def index
    @today_revenue = Transaction.today.sum(:total_price)
    @monthly_revenue = Transaction.where(transaction_date: Time.zone.today.beginning_of_month..Time.zone.now).sum(:total_price)
    @best_sellers = TransactionItem.joins(:product)
                                   .group("products.name")
                                   .order(Arel.sql("SUM(transaction_items.quantity) DESC"))
                                   .limit(5)
                                   .sum(:quantity)
  end
end

