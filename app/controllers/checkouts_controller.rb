class CheckoutsController < ApplicationController
  before_action :authenticate_user!

  def create
    if current_cart.empty?
      redirect_to root_path(open_cart: true), alert: "Votre panier est vide.", status: :see_other
      return
    end

    unless stripe_checkout_enabled?
      redirect_to root_path(open_cart: true), alert: "Stripe n'est pas configuré sur cet environnement.", status: :see_other
      return
    end

    order = build_order_from_cart
    stripe_session = create_checkout_session(order)
    order.update!(stripe_checkout_session_id: stripe_session.id)

    redirect_to stripe_session.url, allow_other_host: true, status: :see_other
  rescue Stripe::StripeError => error
    order&.destroy if order&.persisted? && order.paid_at.blank?
    redirect_to root_path(open_cart: true), alert: error.message, status: :see_other
  end

  def success
    @order = current_user.orders.includes(:order_items).find(params[:order_id])

    checkout_session = Stripe::Checkout::Session.retrieve(params[:session_id])

    if checkout_session.id == @order.stripe_checkout_session_id && checkout_session.payment_status == "paid"
      @order.update!(paid_at: Time.current) if @order.paid_at.blank?
      current_cart.clear
    else
      redirect_to root_path(open_cart: true), alert: "Le paiement n'a pas pu être confirmé.", status: :see_other
    end
  rescue ActiveRecord::RecordNotFound, Stripe::StripeError
    redirect_to root_path(open_cart: true), alert: "Impossible de valider la session Stripe.", status: :see_other
  end

  def cancel
    order = current_user.orders.find_by(id: params[:order_id], paid_at: nil)
    order&.destroy

    redirect_to root_path(open_cart: true), alert: "Paiement annulé. Votre panier est conservé.", status: :see_other
  end

  private

  def build_order_from_cart
    order = current_user.orders.build(
      customer_name: current_user.name,
      customer_email: current_user.email,
      total_cents: current_cart.total_cents,
      status: :pending
    )

    current_cart.items.each do |item|
      order.order_items.build(
        product: item.product,
        name: item.name,
        category: item.category,
        unit_price_cents: item.price_cents,
        quantity: item.quantity,
        emoji: item.emoji
      )
    end

    order.save!
    order
  end

  def create_checkout_session(order)
    Stripe::Checkout::Session.create(
      mode: "payment",
      customer_email: current_user.email,
      client_reference_id: order.id.to_s,
      success_url: success_checkout_url(order_id: order.id, session_id: "{CHECKOUT_SESSION_ID}"),
      cancel_url: cancel_checkout_url(order_id: order.id),
      line_items: order.order_items.map do |item|
        {
          quantity: item.quantity,
          price_data: {
            currency: "eur",
            unit_amount: item.unit_price_cents,
            product_data: {
              name: item.name,
              description: item.category_label
            }
          }
        }
      end
    )
  end
end
