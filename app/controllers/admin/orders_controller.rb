class Admin::OrdersController < Admin::BaseController
  def advance
    order = Order.paid.find(params[:id])
    order.advance_status!

    redirect_to root_path(open_admin: true), notice: "Commande #{order.reference_code} mise à jour.", status: :see_other
  end
end
