require "csv"

module PriceFetchers
  class PcExpress
    FILE_PATH = Rails.root.join("tmp", "pc_express.csv")

    def fetch!
      source = PriceSource.find_by!(slug: "pc-express")

      CSV.foreach(FILE_PATH) do |row|
        row.each do |cell|
          next if cell.nil? || cell.strip.empty?

          cell.scan(/\(([^()-]+)-(\d+)\)/).each do |raw_name, price|
            normalized = PriceNormalizers::PcExpress.normalize(raw_name)
            next if normalized.nil?

            part = Part.where("UPPER(name) LIKE ?", "%#{normalized}%").first
            next unless part

            PriceListing.find_or_create_by!(
              part: part,
              price_source: source,
              price_cents: price.to_i * 100,
              fetched_at: Date.today
            ) do |pl|
              pl.currency = "PHP"
              pl.in_stock = true
              pl.product_url = source.base_url
            end
          end
        end
      end
    end
  end
end
