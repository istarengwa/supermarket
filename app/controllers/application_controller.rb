class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :configure_permitted_parameters, if: :devise_controller?

  helper_method :current_cart, :cart_open?, :admin_panel_open?, :stripe_checkout_enabled?

  private

  def current_cart
    @current_cart ||= Cart.new(session: session)
  end

  def cart_open?
    params[:open_cart].present?
  end

  def admin_panel_open?
    params[:open_admin].present?
  end

  def stripe_checkout_enabled?
    ENV["STRIPE_SECRET_KEY"].present?
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :name ])
  end

  def after_sign_in_path_for(_resource)
    root_path
  end
end
