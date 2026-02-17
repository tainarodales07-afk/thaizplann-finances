Rails.application.routes.draw do
  get "/onboarding", to: "onboarding#index", as: :onboarding
  get "/onboarding/step1", to: "onboarding#step1", as: :onboarding_step1
  get "/onboarding/step2", to: "onboarding#step2", as: :onboarding_step2
  get "/onboarding/step3", to: "onboarding#step3", as: :onboarding_step3

  get "/dashboard", to: "dashboard#index", as: :dashboard
  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  resources :users, only: [ :new, :create ]
  resources :expenses, only: [ :index, :new, :create ]
  resources :weekly_expenses, only: [ :index, :new, :create, :destroy ]
  resources :monthly_summaries, only: [ :index ]
  resource :settings, only: [ :show ] do
    collection do
      patch :update_profile
      patch :update_budget
      patch :update_password
      delete :destroy_account
    end
  end


  resources :houses do
    member do
      post :select
      get :invite
    end
    resources :bills, only: [ :create, :update, :destroy ]
  end

  get "join/:token", to: "houses#join", as: "join_house"

  # METAS FINANCEIRAS
  resources :goals do
    member do
      post :add_amount
    end
  end

  # LISTA DE DESEJOS
  resources :wishlists do
    member do
      post :purchase
    end
  end
  root "onboarding#index"
end
