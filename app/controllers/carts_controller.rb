class CartsController < ApplicationController
  before_action :init_cart

  def show
    @products = Product.find(@cart.keys)
  end

  def add
  product = Product.find(params[:product_id])

  if product.stock <= 0
    redirect_to products_path, alert: "Товар відсутній на складі"
    return
  end

  product_id = product.id.to_s
  @cart[product_id] ||= 0
  @cart[product_id] += 1

  save_cart
  redirect_to products_path, notice: "Товар додано в корзину"
end



  def remove
    @cart.delete(params[:product_id])
    save_cart
    redirect_to cart_path
  end

  private

  def init_cart
    session[:cart] ||= {}
    @cart = session[:cart]
  end

  def save_cart
    session[:cart] = @cart
  end
end
