Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token

  get "testing", to: "testing#index", as: :testing
  # Push lives on its own page so only the push test triggers the permission
  # prompt. The prompt is one-shot per install, so any other test that landed
  # on a page carrying native_push_tag would consume it first.
  get "testing/push", to: "testing#push", as: :testing_push

  get "today", to: "today#index", as: :today
  get "inbox", to: "inbox#index", as: :inbox
  # The title-menu switcher's second entry. A stub that reuses the inbox list;
  # it only needs to resolve so the demo doesn't 404 from the dropdown.
  get "archive", to: "inbox#index", as: :archive
  get "done", to: "done#index", as: :done

  resource :profile, only: [ :show, :edit, :update ]

  resources :todos do
    member do
      patch :complete
      patch :uncomplete
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check

  root "today#index"
end
