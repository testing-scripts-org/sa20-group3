Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  root 'pages#index'

  # User dashboard routes
  get 'dashboard', to: 'dashboard#index'
  get 'dashboard/profile', to: 'dashboard#profile'
  get 'dashboard/settings', to: 'dashboard#settings'

  # API namespace for mobile app
  namespace :api do
    namespace :v1 do
      resources :users, only: [:index, :show, :update]
      resources :posts
      resources :comments, only: [:create, :update, :destroy]
    end
  end
end
