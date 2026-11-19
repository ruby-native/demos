# Per-page navbar logo (`native_navbar_tag logo:`). Boot with
# RUBY_NATIVE_NAVBAR_LOGO=1 so config sets appearance.navbar.logo and the tabs
# start on these pages.
class NavbarLogosController < ApplicationController
  def overview
  end

  def account
  end

  def fees
  end

  def untitled
  end

  def page_title
  end

  def default
    @depth = params.fetch(:depth, 1).to_i
  end
end
