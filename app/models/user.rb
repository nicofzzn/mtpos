class User < ApplicationRecord
  acts_as_tenant(:account)
  has_secure_password
  belongs_to :account
  has_many :refresh_tokens, dependent: :destroy

  validates :name, :email, :role, presence: true
  validates :email, uniqueness: true
end
