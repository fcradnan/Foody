Rails.application.routes.draw do
  get "orders/show"
  # Cart routes
  get "cart", to: "cart#show", as: :cart_show
  get "cart/add/:dish_id", to: "cart#add_item", as: :cart_add_item
  get "cart/remove/:dish_id", to: "cart#remove_item", as: :cart_remove_item
  get "cart/update_quantity", to: "cart#update_quantity", as: :cart_update_quantity
  get "cart/checkout", to: "cart#checkout", as: :cart_checkout
  
  # Checkout routes
  post 'checkout', to: 'checkout#create', as: 'checkout'
  get 'checkout/success', to: 'checkout#success', as: 'checkout_success'
  get 'checkout/cancel', to: 'checkout#cancel', as: 'checkout_cancel'
  
  # Authentication routes
  devise_for :users, controllers: {
    registrations: 'users/registrations',
    sessions: 'users/sessions'
  }
  
  # Root path
  root "home#index"
  
  # Restaurant routes with full CRUD for restaurant owners
  resources :restaurants do
    resources :dishes, except: [:index, :show]
  end
  
  # Order routes
  resources :orders, only: [:show]
  
  # Admin routes
  namespace :admin do
    resources :restaurants
    resources :users
    resources :orders
    root to: 'dashboard#index'
  end
  
  # Restaurant owner routes
  namespace :restaurant_owner do
    resources :restaurants do
      resources :dishes
      resources :orders
    end
    root to: 'dashboard#index'
  end
  
  # Rider routes
  namespace :rider do
    resources :orders, only: [:index, :show, :update]
    root to: 'dashboard#index'
  end
  
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
