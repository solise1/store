class LineItem < ApplicationRecord
  include PublicUid::ModelConcern

  belongs_to :product
  belongs_to :cart, optional: true
  belongs_to :order, optional: true

  def total_price
    price * quantity
  end
end
