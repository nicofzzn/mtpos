class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :account, null: false, foreign_key: true, index: true
      t.references :user, null: false, foreign_key: true   # The cashier who rang it up
      t.string :receipt_number  # e.g., "DEL-20260417-001"
      t.decimal :total_amount, precision: 10, scale: 2
      t.string :payment_method  # 'cash', 'qris', 'card'
      t.string :status          # 'completed', 'refunded'
      t.timestamps
    end
  end
end
