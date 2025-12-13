class Part < ApplicationRecord
  belongs_to :category
  has_many :price_listings, dependent: :destroy

  def best_price
    price_listings
      .where(in_stock: true)
      .order(price_cents: :asc)
      .first
  end
end
