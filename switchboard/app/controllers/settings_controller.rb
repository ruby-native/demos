# Deliberately stack-invariant: always plain ERB, always reached by plain
# anchors, so the switcher works identically under every stack and survives
# switching mid-session. Do not add render_stack here.
class SettingsController < ApplicationController
  def show
    @setting = AppSetting.current
  end

  def update
    AppSetting.current.update!(stack: params.require(:stack))
    redirect_to settings_path, notice: "Switched to #{params[:stack].humanize}. Reload or relaunch the app."
  end
end
