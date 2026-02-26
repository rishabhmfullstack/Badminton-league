class User < ApplicationRecord
  has_many :players, dependent: :destroy
  has_many :matches, dependent: :destroy

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end
