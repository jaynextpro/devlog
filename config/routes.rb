Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token

  resources :posts do
    resources :comments, only: %i[create destroy]
    resource :like, only: %i[create destroy]
  end
  resources :tags, only: :show, param: :name

  get "up" => "rails/health#show", as: :rails_health_check
  root "posts#index"
end
