class Product < ApplicationRecord
  belongs_to :category
  has_many :cart_items
  has_many :order_items

  validates :price, :quantity, presence: true
  validates :quantity, numericality: {greater_than_or_equal_to: 0}
  
end
