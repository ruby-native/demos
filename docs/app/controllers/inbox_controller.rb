class InboxController < ApplicationController
  def index
    # Inbox holds the unscheduled todos; dated ones live on the Today screen, so
    # the list stays clean (no due-date chips).
    @todos = Current.user.todos.pending.where(due_at: nil).order(created_at: :desc)
  end
end
