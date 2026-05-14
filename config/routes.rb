Rails.application.routes.draw do
  devise_for :users

  authenticated :user do
    root "dashboard#index", as: :authenticated_root
  end

  root "dashboard#index"

  resource :dashboard, only: :show, controller: :dashboard
  resources :products
  resources :transactions, only: %i[index show new create] do
    member do
      get :receipt
    end
  end
  resources :reports, only: :index

  get "up" => "rails/health#show", as: :rails_health_check
end

