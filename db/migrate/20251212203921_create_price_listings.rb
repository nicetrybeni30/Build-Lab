class CreatePriceListings < ActiveRecord::Migration[8.1]
  def change
    create_table :price_listings do |t|
      t.references :part, null: false, foreign_key: true
      t.references :price_source, null: false, foreign_key: true
      t.integer :price_cents
      t.string :currency
      t.boolean :in_stock
      t.string :product_url
      t.datetime :fetched_at

      t.timestamps
    end
    add_index :price_listings, :fetched_at
  end
end
