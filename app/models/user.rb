class User < ApplicationRecord
  validates :name, :email, :password, :role, presence: true
  validates :email, uniqueness: true
end
