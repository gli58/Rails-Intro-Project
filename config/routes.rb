Rails.application.routes.draw do
  root 'cities#index'

  resources :cities, only: [ :index, :show ] do
    resources :restaurants, only: [ :index ]
  end

  resources :restaurants, only: [ :index, :show ] do
    collection do
      get 'search'
    end
  end

  get 'about', to: 'pages#about'
end
