class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy

  after_save :process_order

  private

  def process_order
    order_items.each do |item|
      product = item.product

      product.update!(quantity: product.quantity - item.quantity)
      user.update!(purchase_points: user.purchase_points - (item.price * item.quantity))
    end
  end
end
