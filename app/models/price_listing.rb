class PriceListing < ApplicationRecord
  belongs_to :part
  belongs_to :price_source
end
