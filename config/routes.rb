Rails.application.routes.draw do
  # Красивые маршруты статических страниц
  root "static_pages#home"
  get "/help",    to: "static_pages#help"
  get "/about",   to: "static_pages#about"
  get "/contact", to: "static_pages#contact"



  # Signup страница (глава 5)
  get "/signup",  to: "users#new"

  # Если старые тесты ещё используют старые URL’ы — можно оставить и их:
  get "static_pages/home"
  get "static_pages/help"
  get "static_pages/about"

  # Aliases (если где-то ещё живут pages_* маршруты)
  get "pages/home",    to: "static_pages#home",   as: "pages_home"
  get "pages/help",    to: "static_pages#help",   as: "pages_help"
  get "pages/about",   to: "static_pages#about",  as: "pages_about"
  # Контакты через pages/ уже не нужны, если ими не пользуешься — их можно удалить

  # RESTful ресурсы (для scaffold-тестов)
  resources :users
  resources :microposts
end
