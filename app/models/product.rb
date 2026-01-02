# app/models/product.rb
class Product < ApplicationRecord
validates :external_id, presence: true, uniqueness: true
validates :name, presence: true
end