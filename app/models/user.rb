class User < ApplicationRecord
  has_secure_password
  belongs_to :account

  validates :name, :email, :role, presence: true
  validates :email, uniqueness: true
end
