class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy

  before_create :generate_code

  private

  def generate_code
    loop do
      self.code = rand(10000..99999).to_s
      break unless Order.exists?(code: code)
    end
  end
end
