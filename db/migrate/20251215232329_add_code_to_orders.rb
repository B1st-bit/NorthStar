class AddCodeToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :code, :string
  end
end
