require "tabula"

pdf_path = "/home/beni/Projects/build_lab/PC Express Dealers Pricelist.pdf"

extractor = Tabula::Extractor.new(pdf_path)

tables = extractor.extract

puts "Extracted #{tables.size} tables"

tables.first(2).each_with_index do |table, i|
  puts "\n=== TABLE #{i + 1} ==="
  table.each do |row|
    p row
  end
end
