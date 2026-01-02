# app/services/xml_importer.rb
class XmlImporter
  require 'nokogiri'

  def initialize(xml_io)
    @xml = Nokogiri::XML(xml_io)
    @xml.remove_namespaces! # optional, safe to keep
  end

  def import!
    imported = []

    # iterate over <product> elements
    @xml.xpath('//product').each do |node|
      external_id = text_for(node, 'id')
      name        = text_for(node, 'name')
      description = text_for(node, 'description')
      price       = decimal_for(node, 'price')

      next if external_id.blank?

      product = Product.find_or_initialize_by(external_id: external_id)
      product.assign_attributes(
        name: name,
        description: description,
        price: price
      )

      if product.save
        imported << product
      else
        Rails.logger.warn("Failed to import product #{external_id}: #{product.errors.full_messages.join(', ')}")
      end
    end

    imported
  end

  private

  def text_for(node, child_name)
    child = node.at_xpath("./#{child_name}")
    child ? child.text.strip : nil
  end

  def decimal_for(node, child_name)
    value = text_for(node, child_name)
    value.present? ? BigDecimal(value) : nil
  rescue ArgumentError
    nil
  end
end
