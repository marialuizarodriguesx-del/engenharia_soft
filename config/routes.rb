Rails.application.routes.draw do
  resources :movies
  post 'movies/search_tmdb', to: 'movies#search_tmdb'
  root 'movies#index'
end