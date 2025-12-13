# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_12_12_203921) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_categories_on_slug"
  end

  create_table "parts", force: :cascade do |t|
    t.bigint "category_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_parts_on_category_id"
    t.index ["slug"], name: "index_parts_on_slug"
  end

  create_table "price_listings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "currency"
    t.datetime "fetched_at"
    t.boolean "in_stock"
    t.bigint "part_id", null: false
    t.integer "price_cents"
    t.bigint "price_source_id", null: false
    t.string "product_url"
    t.datetime "updated_at", null: false
    t.index ["fetched_at"], name: "index_price_listings_on_fetched_at"
    t.index ["part_id"], name: "index_price_listings_on_part_id"
    t.index ["price_source_id"], name: "index_price_listings_on_price_source_id"
  end

  create_table "price_sources", force: :cascade do |t|
    t.string "base_url"
    t.datetime "created_at", null: false
    t.string "name"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_price_sources_on_slug"
  end

  add_foreign_key "parts", "categories"
  add_foreign_key "price_listings", "parts"
  add_foreign_key "price_listings", "price_sources"
end
