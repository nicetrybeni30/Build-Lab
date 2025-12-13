require "csv"

file = "tmp/pc_express.csv"

results = []

CSV.foreach(file) do |row|
  row.each do |cell|
    next if cell.nil? || cell.strip.empty?

    # Extract patterns like (something-12345)
    cell.scan(/\(([^()-]+)-(\d+)\)/).each do |name_part, price|
      results << {
        raw_cell: cell,
        extracted_name: name_part.strip,
        price: price.to_i
      }
    end
  end
end

results.first(15).each do |r|
  puts "#{r[:extracted_name]} => #{r[:price]}"
end

puts "\nTotal extracted entries: #{results.size}"
