Rails.application.routes.draw do
  # Static pages
  get 'static_pages/home'
  get 'static_pages/help'
  get 'static_pages/about'
  get "static_pages/contacts"

  # Aliases (если где-то тесты/старый код обращаются к pages_* маршрутaм)
  get 'pages/home', to: 'static_pages#home', as: 'pages_home'
  get 'pages/help', to: 'static_pages#help', as: 'pages_help'
  get 'pages/about', to: 'static_pages#about', as: 'pages_about'
  get "pages/contacts", to: "static_pages#contacts", as: "pages_contacts"

  # RESTful resources required by tests
  resources :users
  resources :microposts

  # Root
  root 'static_pages#home'
end
