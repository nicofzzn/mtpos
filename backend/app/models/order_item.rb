class OrderItem < ApplicationRecord
  acts_as_tenant :account

  belongs_to :account
  belongs_to :order
  belongs_to :product
end
