require "test_helper"

class ProductTest < ActiveSupport::TestCase
  test "product is valid" do
    product = Product.new(
      title: "Ялинка",
      description: "Новорічна ялинка",
      price: 799,
      stock: 10
    )
    assert product.valid?
  end

  test "product is invalid without price" do
    product = Product.new(title: "Ялинка")
    assert_not product.valid?
  end
end
