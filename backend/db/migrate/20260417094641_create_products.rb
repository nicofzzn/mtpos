class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.references :account, null: false, foreign_key: true, index: true
      t.string :name             # e.g., "Es Teh Kampul", "Kopi Susu"
      t.string :sku              # Barcode or unique identifier
      t.decimal :price, precision: 10, scale: 2
      t.boolean :track_inventory, default: true # Some items (like "Extra Sugar") might not be tracked
      t.integer :current_stock, default: 0
      t.timestamps
    end
  end
end
