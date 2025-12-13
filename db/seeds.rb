# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clear data (order matters because of FK constraints)
PriceListing.delete_all
PriceSource.delete_all
Part.delete_all
Category.delete_all

# Categories
cpu = Category.create!(name: "CPU", slug: "cpu")
gpu = Category.create!(name: "GPU", slug: "gpu")

# Parts
cpu_part = Part.create!(
  name: "Intel Core i5 12400F",
  slug: "intel-i5-12400f",
  description: "6-core Alder Lake CPU",
  category: cpu
)

gpu_part = Part.create!(
  name: "AMD Radeon RX 6600",
  slug: "amd-rx-6600",
  description: "8GB midrange GPU",
  category: gpu
)

# Price source
store = PriceSource.create!(
  name: "Sample PC Store",
  slug: "sample-store",
  base_url: "https://example.com"
)

# Price listings
PriceListing.create!(
  part: cpu_part,
  price_source: store,
  price_cents: 699_00,
  currency: "PHP",
  in_stock: true,
  product_url: "https://example.com/i5",
  fetched_at: Time.current
)

PriceListing.create!(
  part: gpu_part,
  price_source: store,
  price_cents: 10999_00,
  currency: "PHP",
  in_stock: true,
  product_url: "https://example.com/rx6600",
  fetched_at: Time.current
)
