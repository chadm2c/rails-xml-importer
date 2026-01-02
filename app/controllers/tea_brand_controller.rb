class TeaBrandController < ApplicationController
  skip_before_action :authenticate_user!, only: [:home]
  layout 'tea_brand'
  
  def home
  end
end
