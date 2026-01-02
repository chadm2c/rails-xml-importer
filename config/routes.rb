# config/routes.rb
Rails.application.routes.draw do
  get "tea_brand/home"
  devise_for :users
  root 'products#index'
  resources :products, only: [:index, :show, :new] do
    collection do
      post :import
    end
  end
end