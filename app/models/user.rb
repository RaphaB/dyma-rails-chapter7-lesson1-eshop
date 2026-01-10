class User < ApplicationRecord
  has_many :reviews

  validates :email, :first_name, :last_name, presence: true
  validates :email, uniqueness: true
end
