# A multi-step "add player" flow for testing modal presentation in Advanced
# Mode. Only the entry is reached by a link; later steps arrive by GET form
# submit and POST redirect, which no link attribute can mark.
class ModalFlowsController < ApplicationController
  helper_method :chain?, :declared?, :flow_params, :search_path, :details_path

  PLAYERS = [ "Alex Morgan", "Lucy Bronze", "Leah Williamson", "Sam Kerr", "Mary Earps", "Lauren James" ].freeze

  def index
  end

  def add
  end

  def search
    @query = params[:q].to_s.strip
    @players = PLAYERS.select { |name| name.downcase.include?(@query.downcase) }
  end

  def start_new_player
    redirect_to details_path(name: params[:name], **flow_params)
  end

  def details
    @name = params[:name].to_s
  end

  def create
    notice = "Added #{params[:name].presence || "player"}"
    case params[:finish]
    when "recede" then recede_or_redirect_to modal_flows_path, notice: notice
    when "refresh" then refresh_or_redirect_to modal_flows_path, notice: notice
    else redirect_to modal_flows_path, notice: notice
    end
  end

  private

  def chain?
    params[:chain].present? || request.path.start_with?("/testing/modal/chain")
  end

  # The marked-link flow: every link in it carries data-native-presentation and
  # every step reached by a form declares itself with native_presentation_tag.
  def declared?
    params[:declared].present?
  end

  def flow_params
    { chain: chain? || nil, declared: declared? || nil }.compact
  end

  def search_path(...)
    chain? ? modal_chain_search_path(...) : modal_flow_search_path(...)
  end

  def details_path(...)
    chain? ? modal_chain_details_path(...) : modal_flow_details_path(...)
  end
end
