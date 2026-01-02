# app/controllers/products_controller.rb
class ProductsController < ApplicationController
  before_action :authenticate_user!
  
def index
@products = Product.all

if params[:q].present?
  term = "%#{params[:q].strip}%"
  @products = @products.where("name LIKE :t OR external_id LIKE :t OR description LIKE :t", t: term)
end

if params[:price_min].present?
  @products = @products.where("price >= ?", params[:price_min])
end

if params[:price_max].present?
  @products = @products.where("price <= ?", params[:price_max])
end

@products = @products.order(created_at: :desc).limit(200)
respond_to do |format|
  format.html
  format.turbo_stream
end
end


def show
@product = Product.find(params[:id])
end


def new
# UI for uploading XML
end


def import
if params[:xml_file].present?
importer = XmlImporter.new(params[:xml_file].read)
products = importer.import!
redirect_to products_path, notice: "Imported #{products.size} products."
else
redirect_to new_product_path, alert: 'Please attach an XML file.'
end
end
end