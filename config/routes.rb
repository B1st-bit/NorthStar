Rails.application.routes.draw do
  # Головна сторінка
  root "home#index"

  # Домашні сторінки
  get "home/index"
  get "dashboard/index", as: :dashboard

  # Користувачі (реєстрація)
  resources :users, only: [:new, :create]

  # Сесія (вхід / вихід)
  resource :session, only: [:new, :create, :destroy]

  # Товари
  resources :products

  # Корзина
  get "/cart", to: "carts#show", as: :cart
  post "/cart/add/:product_id", to: "carts#add", as: :add_cart
  delete "/cart/remove/:product_id", to: "carts#remove", as: :remove_cart

  # Замовлення
  resources :orders, only: [:index, :new, :create]

  # Відгуки
  resources :reviews, only: [:new, :create]

  resources :feedbacks, only: [:new, :create, :index]

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
