class CartItemsController < ApplicationController
  def create
    product = Product.active.find(params[:product_id])
    current_cart.add(product.id)

    redirect_to root_path(open_cart: true), notice: "#{product.name} ajouté au panier.", status: :see_other
  end

  def update
    current_cart.update(params[:id], params[:quantity])

    redirect_to root_path(open_cart: true), notice: "Panier mis à jour.", status: :see_other
  end

  def destroy
    current_cart.remove(params[:id])

    redirect_to root_path(open_cart: true), notice: "Article retiré du panier.", status: :see_other
  end
end
