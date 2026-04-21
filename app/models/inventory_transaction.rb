class InventoryTransaction < ApplicationRecord
  acts_as_tenant :account
  belongs_to :account
  belongs_to :user
  belongs_to :product

  enum :transaction_type, [
    :initial_stock,   # Creating the product for the first time
    :restock,         # Buying more from a supplier
    :sale,            # Customer bought an item (usually a negative quantity)
    :adjustment,      # Manual fix (e.g., you counted 10 but system says 11)
    :damage           # Item broke or expired
  ]

  validates :transaction_type, :quantity, presence: true

  after_commit :update_product_stock_cache, on: [ :create, :destroy ]

  private

  def update_product_stock_cache
    return if self.product.destroyed? || self.product.frozen? # skip this callback if product is going to be destroyed

    self.product.update_stock_cache!
  end
end
