# lib/tasks/import_xml.rake
namespace :xml do
desc 'Import XML file to products (usage: rake xml:import FILE=path/to/file.xml)'
task import: :environment do
file = ENV['FILE']
raise 'Please pass FILE=path/to/file.xml' unless file && File.exist?(file)


importer = XmlImporter.new(File.open(file))
products = importer.import!
puts "Imported #{products.size} products"
end
end