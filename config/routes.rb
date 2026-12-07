Rails.application.routes.draw do
  get "salesforce_integrations/new"
  get "salesforce_integrations/update"
  get "users/show"
  get "/privacy", to: "pages#privacy"
  get "/terms", to: "pages#terms"
  get "/auth/:provider/callback", to: "sessions#create"
  get "/auth/failure", to: "sessions#failure"
  delete "/logout", to: "sessions#destroy"

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  root "inventories#index"
  resources :inventories
  resources :users, only: [:show]
  resource :salesforce_integration, only: [:new, :create]
  resources :inventory_tickets, only: [:new, :create]
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
