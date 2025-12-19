class Product < ApplicationRecord
  has_one_attached :image
  validates :title, :price, presence: true
  has_many :order_items
  has_many :reviews
end