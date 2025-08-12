Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  
  # create new
  get "pets/new", to: "pets#new", as: :new_pet
  post "pets",    to: "pets#create"

  # see all
  root to: "pets#index"

  # see one
  get "pets/:id", to: "pets#show", as: :pet

  # update pet status
  get "pets/:id/edit", to: "pets#edit", as: :edit_pet
  patch "pets/:id",    to: "pets#update"
end
