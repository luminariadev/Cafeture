class DashboardController < ApplicationController
  def show
    redirect_to root_path
  end

  def index
    today = Time.zone.today

    @transactions_today = Transaction.where(transaction_date: today.all_day)
    @total_transactions_today = @transactions_today.count
    @total_revenue = @transactions_today.sum(:total_price)
    @product_count = Product.count
    @low_stock_products = Product.low_stock.order(:stock)
    @recent_transactions = Transaction.includes(:user).recent.limit(5)
  end
end
