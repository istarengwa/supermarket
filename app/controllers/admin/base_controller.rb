class Admin::BaseController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!

  private

  def require_admin!
    redirect_to root_path, alert: "Accès administrateur requis.", status: :see_other unless current_user.admin?
  end
end
