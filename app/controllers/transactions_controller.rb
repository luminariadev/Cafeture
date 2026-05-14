class TransactionsController < ApplicationController
  def index
    @start_date = parse_date(params[:start_date])
    @end_date = parse_date(params[:end_date])
    @transactions = Transaction.includes(:user).recent
    @transactions = @transactions.between_dates(@start_date, @end_date) if @start_date && @end_date
  end

  def show
    @transaction = Transaction.includes(transaction_items: :product).find(params[:id])
  end

  def new
    @products = Product.available.includes(:category, image_attachment: :blob).order(:name)
    @transaction = Transaction.new(payment_method: "cash")
  end

  def create
    service = TransactionService.new(
      user: current_user,
      payment_method: transaction_params[:payment_method],
      items: transaction_params.fetch(:items, {})
    )

    result = service.call

    if result.success?
      redirect_to receipt_transaction_path(result.transaction), notice: "Transaction completed."
    else
      @products = Product.available.includes(:category, image_attachment: :blob).order(:name)
      @transaction = Transaction.new(payment_method: transaction_params[:payment_method])
      flash.now[:alert] = result.error
      render :new, status: :unprocessable_entity
    end
  end

  def receipt
    @transaction = Transaction.includes(:user, transaction_items: :product).find(params[:id])
    render :show
  end

  private

  def transaction_params
    params.fetch(:transaction, {}).permit(:payment_method, items: %i[product_id quantity])
  end

  def parse_date(value)
    Date.parse(value) if value.present?
  rescue Date::Error
    nil
  end
end
