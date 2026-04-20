class Account < ApplicationRecord
  has_many :users, dependent: :destroy

  validates :name, :subdomain, presence: true
  validates :subdomain, uniqueness: true
end
