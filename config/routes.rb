Rails.application.routes.draw do
  get "pages/home"
  resource :session
  resources :passwords, param: :token
  get "up" => "rails/health#show", as: :rails_health_check
  get "search", to: "searches#index", as: :search

  resource :registration, only: %i[new create]

  resources :events, only: %i[index show new create edit update] do
    resource :participation, only: %i[create destroy]
  end

  resources :groups, only: %i[index show] do
    resource :membership, only: %i[create destroy], controller: "group_memberships"
  end

  resource :profile, only: %i[show edit update]
  root "pages#home"
end
