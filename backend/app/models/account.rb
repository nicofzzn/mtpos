class Account < ApplicationRecord
  has_many :users, dependent: :destroy
  has_many :products, dependent: :destroy
  has_many :orders, dependent: :destroy

  validates :name, :subdomain, presence: true
  validates :subdomain, uniqueness: true
end
