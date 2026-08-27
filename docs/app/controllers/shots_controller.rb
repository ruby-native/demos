# Capture-only surface for the docs screenshots. Every native element is off
# unless a query param turns it on, so a shot shows the one feature its docs
# page documents and nothing else. Routed in development only.
class ShotsController < ApplicationController
  allow_unauthenticated_access

  layout "shots"

  # The two rows the shipped docs captures show. Named rather than "the first
  # two seeded" so reordering the seeds can't silently reshoot every list.
  # The detail screen uses the first, which is the one carrying notes.
  ROWS = [ "Plan weekend trip", "Cancel old gym membership" ].freeze

  def list
    @todos = rows
  end

  def detail
    @todo = rows.first
  end

  def form
    @todo = Todo.new
  end

  private

  def rows
    ROWS.map do |title|
      user.todos.find_by(title: title) ||
        raise("No seeded todo titled #{title.inspect}. Run bin/rails db:seed first.")
    end
  end

  def user
    @user ||= User.order(:id).first || raise("No seeded user. Run bin/rails db:seed first.")
  end
end
