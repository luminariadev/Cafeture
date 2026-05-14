class CreateTransactionItems < ActiveRecord::Migration[8.0]
  def change
    create_table :transaction_items do |t|
      t.references :transaction, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity, null: false
      t.decimal :subtotal, precision: 12, scale: 2, null: false, default: 0
      t.timestamps
    end
  end
end

