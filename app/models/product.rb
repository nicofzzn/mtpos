class Product < ApplicationRecord
  acts_as_tenant :account
  belongs_to :account
  has_many :inventory_transactions, dependent: :destroy

  validates :name, :sku, :price, presence: true
  validates :sku, uniqueness: true
  validates :current_stock, numericality: { greater_than_or_equal_to: 0 }

  scope :active, -> { where(active: true) }
  scope :inactive, -> { where(active: false) }

  def update_stock_cache!
    self.update!(current_stock: inventory_transactions.sum(:quantity))
  end
end
