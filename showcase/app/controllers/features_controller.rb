class FeaturesController < ApplicationController
  def index
  end

  def show
    @feature = Feature.find(params[:id])
    render @feature.slug.underscore
  end

  def submit_form
    redirect_to submitted_form_features_path, notice: "Note saved"
  end

  def submitted_form
  end
end
