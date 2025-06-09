Rails.application.routes.draw do
  resources :posts
  get "about", to: "about#index"

  root "main#home"
end
