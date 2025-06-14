Rails.application.routes.draw do
  resources :posts do
    resources :comments
  end

  get "sign_in", to: "sessions#new"
  post "sign_in", to: "sessions#create"

  get "sign_up", to: "registrations#new"
  post "sign_up", to: "registrations#create"

  delete "sign_out", to: "sessions#destroy"

  get "edit_account", to: "registrations#edit"
  patch "edit_account", to: "registrations#update"
  delete "edit_account", to: "registrations#destroy"

  get "user_profile/:id", to: "users#profile", as: "userProfile"

  require "sidekiq/web"
  mount Sidekiq::Web => "/sidekiq"

  get "about", to: "about#index"

  root "main#home"
end
