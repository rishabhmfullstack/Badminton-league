Rails.application.routes.draw do
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check

  root "leaderboard#index"
  resources :players, only: [ :index, :new, :create, :destroy ]
  resources :matches, only: [ :index, :show, :new, :create, :edit, :update, :destroy ]
  get "leaderboard", to: "leaderboard#index", as: :leaderboard
end
