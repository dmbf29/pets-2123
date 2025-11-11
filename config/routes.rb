Rails.application.routes.draw do
  # verb '/path', to: 'controller#action', as: :prefix

  # # CRUD Routes
  # # See all pets
  # get '/pets', to: 'pets#index', as: :pets

  # # form
  # get '/pets/new', to: 'pets#new', as: :new_pet
  # # create the instance
  # post '/pets', to: 'pets#create'

  # # See one pet
  # get '/pets/:id', to: 'pets#show', as: :pet

  # # Return a pet
  # delete '/pets/:id', to: 'pets#destroy'
  resources :pets, only: [:index, :show, :new, :create, :destroy]
end
