require "test_helper"

class CartsControllerTest < ActionDispatch::IntegrationTest
  test "can add product to cart" do
    product = products(:one)

    post add_cart_path(product_id: product.id)

    assert session[:cart][product.id.to_s] > 0
  end
end
