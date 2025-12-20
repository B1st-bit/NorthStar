require "test_helper"

class OrderTest < ActiveSupport::TestCase
  test "order belongs to user" do
    user = users(:one)
    order = user.orders.create(
      status: "new",
      delivery_method: "Нова Пошта",
      payment_method: "Картка",
      total_price: 1000
    )
    assert_equal user.id, order.user_id
  end
end
