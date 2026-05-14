class CreateTransactions < ActiveRecord::Migration[8.0]
  def change
    create_table :transactions do |t|
      t.references :user, foreign_key: true
      t.decimal :total_price, precision: 12, scale: 2, null: false, default: 0
      t.integer :payment_method, null: false, default: 0
      t.datetime :transaction_date, null: false
      t.timestamps
    end
  end
end

