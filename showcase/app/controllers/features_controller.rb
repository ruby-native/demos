class FeaturesController < ApplicationController
  def index
    # A session cookie, so the dot comes back on every app launch.
    cookies[:features_visited] = true
  end

  def show
    @feature = Feature.find(params[:id])
    render @feature.key
  end

  def submit_form
    # A param, not the flash, so the note survives a pull-to-refresh.
    redirect_to submitted_form_features_path(note: params[:note].to_s.strip.first(500).presence), notice: t("features.submitted_form.notice")
  end

  def submitted_form
  end

  def send_notification
    if Current.user.push_devices.none?
      redirect_to feature_path("push-notifications"), alert: t("features.push_notifications.no_device")
    else
      delay = params[:delay].to_i.clamp(0, 10)
      ReadingReminderJob.set(wait: delay.seconds).perform_later(Current.user)
      redirect_to feature_path("push-notifications"), notice: t(delay.zero? ? "features.push_notifications.sent" : "features.push_notifications.scheduled")
    end
  end
end
