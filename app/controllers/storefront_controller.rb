class StorefrontController < ApplicationController
  helper_method :current_category, :current_sort, :current_min_price, :current_max_price

  def index
    @products = filtered_products
    load_admin_data if current_user&.admin?
  end

  private

  def filtered_products
    scope = Product.active.ordered

    if current_category.present? && Product.categories.key?(current_category)
      scope = scope.where(category: Product.categories.fetch(current_category))
    end

    if current_min_price.present?
      scope = scope.where("price_cents >= ?", (current_min_price.to_f * 100).round)
    end

    if current_max_price.present?
      scope = scope.where("price_cents <= ?", (current_max_price.to_f * 100).round)
    end

    case current_sort
    when "price-asc"
      scope.order(:price_cents, :name)
    when "price-desc"
      scope.order(price_cents: :desc, name: :asc)
    when "name"
      scope.order(:name)
    else
      scope
    end
  end

  def current_category
    params[:category].to_s.presence
  end

  def current_sort
    params[:sort].to_s.presence || "default"
  end

  def current_min_price
    params[:min_price].to_s.presence
  end

  def current_max_price
    params[:max_price].to_s.presence
  end

  def load_admin_data
    @admin_orders = Order.paid.includes(:user, :order_items).recent_first
    @admin_stats = {
      orders: @admin_orders.size,
      revenue_cents: @admin_orders.sum(:total_cents),
      products_sold: @admin_orders.sum(&:items_count),
      customers: @admin_orders.map(&:customer_email).uniq.size
    }
  end
end
