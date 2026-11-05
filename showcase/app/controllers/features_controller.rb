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
end
