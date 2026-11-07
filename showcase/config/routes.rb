Rails.application.routes.draw do
  resource :session
  resource :demo_session, only: :create

  resources :books, except: %i[edit update] do
    member do
      patch :change_status
      get "progress/edit", action: :progress, as: :edit_progress
      patch :progress, action: :update_progress
    end
    collection do
      get "manual/new", action: :manual, as: :manual
    end
  end

  get "discover", to: "pages#discover"
  get "polish/with",    to: "polish#with",    as: :polish_with
  get "polish/without", to: "polish#without", as: :polish_without
  get "stats",    to: "pages#stats"
  get "profile",  to: "pages#profile"

  resources :features, only: %i[index show] do
    collection do
      # A /new path, so the app presents the form as a modal.
      get "forms/new", action: :show, defaults: { id: "forms" }, as: :new_form
      post "forms", action: :submit_form, as: :submit_form
      get "forms/saved", action: :submitted_form, as: :submitted_form
      post "push-notifications", action: :send_notification, as: :send_notification
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check

  root "books#index"
end
