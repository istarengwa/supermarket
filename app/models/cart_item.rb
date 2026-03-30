class CartItem
  attr_reader :product, :quantity

  delegate :badge, :category, :category_label, :description, :emoji, :id, :name, :price_cents, to: :product

  def initialize(product:, quantity:)
    @product = product
    @quantity = quantity
  end

  def total_cents
    price_cents * quantity
  end
end
