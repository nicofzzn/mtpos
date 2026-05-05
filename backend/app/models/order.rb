class Order < ApplicationRecord
  acts_as_tenant :account

  belongs_to :account
  belongs_to :user
  has_many :order_items, dependent: :destroy
end
