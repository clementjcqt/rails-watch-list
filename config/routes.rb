Rails.application.routes.draw do
  root to: "lists#index"
  resources :lists, except: [:index, :edit, :update, :destroy] do
    resources :bookmarks, only: [:new, :create, :destroy]
  end
end
