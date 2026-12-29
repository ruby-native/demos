# The runtime stack switch. Each GET action sets its ivars (for the ERB
# stacks) and calls render_stack with props (for the Inertia stacks); the
# DB-backed setting decides which path renders, per request, no restart.
module StackRendering
  extend ActiveSupport::Concern

  included do
    helper_method :current_stack, :turbo_enabled?, :inertia_stack?
  end

  def current_stack
    @current_stack ||= AppSetting.current.stack
  end

  def inertia_stack? = current_stack.start_with?("inertia")
  def turbo_enabled? = current_stack == "turbo"

  # Component name is derived (tasks#index -> "Tasks/Index"); each client
  # entrypoint resolves it inside its own pages/react or pages/vue tree, so
  # React and Vue share component names.
  def render_stack(component = nil, props: {})
    return unless inertia_stack?
    component ||= "#{controller_name.camelize}/#{action_name.camelize}"
    render inertia: component, props: props
  end

  # Validation failures: ERB re-renders the form with a 422, Inertia
  # redirects back with the error bag (its convention).
  def render_stack_invalid(errors, template:, path:)
    if inertia_stack?
      redirect_to path, inertia: { errors: errors.to_hash(true).transform_values(&:to_sentence) }
    else
      render template, status: :unprocessable_entity
    end
  end
end
