class OrdersController < ApplicationController
  before_action :require_login

  def new
    @cart = session[:cart] || {}
    @products = Product.find(@cart.keys)
  end

  def index
    @orders = current_user.orders.includes(order_items: :product)
  end

  def create
  @cart = session[:cart]
  return redirect_to cart_path, alert: "Корзина пуста" if @cart.blank?

  @products = Product.find(@cart.keys)

  ActiveRecord::Base.transaction do
    @order = current_user.orders.create!(
      delivery_method: params[:delivery],
      payment_method: params[:payment],
      status: "new",
      total_price: 0
    )

    total = 0

    @cart.each do |product_id, quantity|
      product = Product.lock.find(product_id)

      if product.stock < quantity
        raise "Недостатньо товару: #{product.title}"
      end

      sum = product.price * quantity

      @order.order_items.create!(
        product: product,
        quantity: quantity,
        price: product.price
      )

      product.update!(stock: product.stock - quantity)
      total += sum
    end

    @order.update!(total_price: total)
    session[:cart] = {}

    redirect_to orders_path, notice: "Замовлення успішно оформлено 🎉"
  end

rescue => e
  flash.now[:alert] = e.message
  render :new, status: :unprocessable_entity
end



  private

  def require_login
    redirect_to new_session_path unless current_user
  end
end
