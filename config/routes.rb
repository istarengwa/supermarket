Rails.application.routes.draw do
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  root "storefront#index"

  resources :cart_items, only: [ :create, :update, :destroy ]
  resource :checkout, only: [ :create ] do
    get :success
    get :cancel
  end

  namespace :admin do
    resources :orders, only: [] do
      patch :advance, on: :member
    end
  end
end
