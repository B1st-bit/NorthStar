class CreateDeliveries < ActiveRecord::Migration[8.1]
  def change
    create_table :deliveries do |t|
      t.string :name
      t.decimal :price

      t.timestamps
    end
  end
end
