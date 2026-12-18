Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token

  get "testing", to: "testing#index", as: :testing
  # Push lives on its own page so only the push test triggers the permission
  # prompt. The prompt is one-shot per install, so any other test that landed
  # on a page carrying native_push_tag would consume it first.
  get "testing/push", to: "testing#push", as: :testing_push
  # A fixed full-viewport chat shell, on its own page so its `position:
  # fixed` composer can never overlap another test's content.
  get "testing/keyboard", to: "testing#keyboard", as: :testing_keyboard
  # Multi-step modal flows. Only `/new` paths match the bundled modal rule.
  scope "testing/modal", controller: :modal_flows do
    get "/", action: :index, as: :modal_flows
    get "players/add", action: :add, as: :modal_flow_add
    get "players/new", action: :add, as: :modal_flow_new
    get "players/search", action: :search, as: :modal_flow_search
    post "players/start", action: :start_new_player, as: :modal_flow_start
    get "players/details", action: :details, as: :modal_flow_details
    post "players", action: :create, as: :modal_flow_create
    get "season/edit", action: :edit_season, as: :modal_flow_season_edit
    patch "season", action: :update_season, as: :modal_flow_season
    # Every step ends in /new, standing in for each page declaring itself modal.
    get "chain/players/new", action: :add, as: :modal_chain_add
    get "chain/players/search/new", action: :search, as: :modal_chain_search
    get "chain/players/details/new", action: :details, as: :modal_chain_details
  end
  scope "testing/navbar_logo", controller: :navbar_logos do
    get "/", action: :overview, as: :navbar_logo_overview
    get "account", action: :account, as: :navbar_logo_account
    get "fees", action: :fees, as: :navbar_logo_fees
    get "untitled", action: :untitled, as: :navbar_logo_untitled
    get "default", action: :default, as: :navbar_logo_default
    get "page_title", action: :page_title, as: :navbar_logo_page_title
  end
  # Switches the session between the two seeded accounts without a full-page
  # navigation, which is what lets the UI suites change `identity` while `tabs`
  # never moves. Drawn only on test-support servers (bin/ci) — it would be an
  # account-takeover endpoint anywhere else.
  if ENV["RUBY_NATIVE_TEST_SUPPORT"]
    post "testing/switch_account", to: "testing#switch_account", as: :testing_switch_account
    # A button the UI suites can tap, where the profile's <select> needs a native picker.
    post "testing/locale", to: "testing#locale", as: :testing_locale
    # Unauthenticated so a suite's tearDown can put every account back in English.
    post "testing/reset_locale", to: "testing#reset_locale", as: :testing_reset_locale
  end

  # Capture-only surface for the docs screenshots. Never drawn alongside the
  # test surfaces above: a capture must not be able to show one.
  if Rails.env.development? && !ENV["RUBY_NATIVE_TEST_SUPPORT"]
    get "shots/list",   to: "shots#list",   as: :shot_list
    get "shots/detail", to: "shots#detail", as: :shot_detail
    get "shots/form",   to: "shots#form",   as: :shot_form
  end

  get "today", to: "today#index", as: :today
  get "inbox", to: "inbox#index", as: :inbox
  # The title-menu switcher's second entry. A stub that reuses the inbox list;
  # it only needs to resolve so the demo doesn't 404 from the dropdown.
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
