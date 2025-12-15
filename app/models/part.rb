class Part < ApplicationRecord
  belongs_to :category
  has_many :price_listings, dependent: :destroy

  # call function to get the price
  def best_price
    price_listings
      .where(in_stock: true)
      .order(price_cents: :asc)
      .first
  end
end
