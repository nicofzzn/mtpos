Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      constraints ->(request) { !request.subdomain.present? } do
        scope "auth" do
          post "register", to: "registration#create"
          post "login", to: "authentication#login"
          post "logout", to: "authentication#logout"
          post "refresh_token", to: "refresh_tokens#create"
        end
      end

      constraints ->(request) { request.subdomain.present? } do
        get "me", to: "authentication#me", scope: :auth
        resources :orders, only: [ :index, :create, :show ]
        resources :inventory_transactions, only: [ :index ]
        resources :inventory_adjustments, only: [ :create ]
        resources :restocks, only: [ :create ]
        resources :products
        resources :users
      end
    end
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  match "*unmatched", to: "application#route_not_found", via: :all

  # Defines the root path route ("/")
  # root "posts#index"
end
