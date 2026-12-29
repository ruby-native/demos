Rails.application.routes.draw do
  resources :tasks do
    patch :complete, on: :member
  end
  get "archive", to: "archive#index"
  resource :settings, only: %i[show update]

  # Redirect, don't render: the native navigator identifies screens by URL,
  # and an alias (/ rendering the same page as /tasks) defeats its dedupe.
  root to: redirect("/tasks")

  get "up" => "rails/health#show", as: :rails_health_check
end
