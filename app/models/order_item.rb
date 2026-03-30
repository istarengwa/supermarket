class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  enum :category, Product.categories

  validates :name, :emoji, presence: true
  validates :unit_price_cents, numericality: { greater_than: 0 }
  validates :quantity, numericality: { greater_than: 0 }

  def total_cents
    unit_price_cents * quantity
  end

  def category_label
    Product::CATEGORY_LABELS.fetch(category, category.humanize)
  end
end
