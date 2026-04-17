class CreateInventoryTransactions < ActiveRecord::Migration[8.1]
  def change
    create_table :inventory_transactions do |t|
      t.references :account, null: false, foreign_key: true, index: true
      t.references :product, null: false, foreign_key: true
      t.references :user, foreign_key: true      # Who made the change?
      t.string :transaction_type  # 'sale', 'restock', 'spoilage', 'adjustment'
      t.integer :quantity         # Positive for restock, negative for sales/spoilage (e.g., -2, +50)
      t.string :notes             # e.g., "Spilled on counter", "Order #1024"
      t.timestamps
    end
  end
end
