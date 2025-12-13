class CreatePriceSources < ActiveRecord::Migration[8.1]
  def change
    create_table :price_sources do |t|
      t.string :name
      t.string :slug
      t.string :base_url

      t.timestamps
    end
    add_index :price_sources, :slug
  end
end
