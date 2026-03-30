class Cart
  def initialize(session:)
    @session = session
  end

  def items
    products = Product.active.where(id: basket.keys).index_by(&:id)

    basket.each_with_object([]) do |(product_id, quantity), collection|
      product = products[product_id.to_i]
      next unless product

      collection << CartItem.new(product:, quantity: quantity.to_i)
    end
  end

  def add(product_id, quantity = 1)
    basket[product_id.to_s] = basket.fetch(product_id.to_s, 0) + quantity.to_i
  end

  def update(product_id, quantity)
    quantity = quantity.to_i

    if quantity <= 0
      basket.delete(product_id.to_s)
    else
      basket[product_id.to_s] = quantity
    end
  end

  def remove(product_id)
    basket.delete(product_id.to_s)
  end

  def count
    basket.values.sum
  end

  def total_cents
    items.sum(&:total_cents)
  end

  def empty?
    basket.empty?
  end

  def clear
    @session[:cart] = {}
  end

  private

  def basket
    @session[:cart] ||= {}
  end
end
