# Exercises native integrations that have no home on a recording page. CI UI
# tests reach it through the env-gated link on the profile page. Keep new
# test-only surfaces under this namespace so recordings never see them.
class TestingController < ApplicationController
  def index
  end

  def push
  end

  def keyboard
  end

  # Signs the demo into its other seeded account the way a real app's XHR
  # sign-in does: no redirect, no navigation, just a new session cookie. The UI
  # suites pair it with a same-URL `Turbo.visit(..., { action: "replace" })`, so
  # the page comes back with a different `data-native-identity` while
  # `native_tabs_tag` renders exactly as before. Only the identity signal can
  # see that, and what it must do is rebuild the app's shell.
  def switch_account
    # Resolved before terminate_session, which clears Current.user.
    other = other_account
    terminate_session
    start_new_session_for other
    head :ok
  end

  private

  # The account to switch into, created on demand so switching works against a
  # database seeded before the second account existed. Nothing else in the demo
  # creates users, so "any user that isn't the current one" is unambiguous.
  def other_account
    User.where.not(id: Current.user.id).order(:id).first || User.create!(
      email_address: "second@example.com",
      name: "Second Account",
      password: "password123",
      password_confirmation: "password123"
    )
  end
end
