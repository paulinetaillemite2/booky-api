Rails.application.routes.draw do
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  mount Rswag::Ui::Engine => "/api-docs"
  mount Rswag::Api::Engine => "/api-docs"

  namespace :api do
    namespace :v1 do
      post :register, to: "registrations#create"
      post :login, to: "sessions#create"
      get :me, to: "me#show"

      resources :user_books, only: %i[index create update destroy]

      resources :loans, only: [:create] do
        collection do
          get :lent
          get :borrowed
        end
        member do
          patch :complete
        end
      end
    end
  end
end
