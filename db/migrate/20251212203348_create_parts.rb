class CreateParts < ActiveRecord::Migration[8.1]
  def change
    create_table :parts do |t|
      t.string :name
      t.string :slug
      t.text :description
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end
    add_index :parts, :slug
  end
end
