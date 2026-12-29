class ApplicationController < ActionController::Base
  include StackRendering
  include RubyNative::InertiaSupport

  allow_browser versions: :modern

  inertia_share flash: -> { { notice: flash.notice, alert: flash.alert } }
end
