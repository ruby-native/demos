class ArchiveController < ApplicationController
  def index
    @tasks = Task.archived
    render_stack props: { tasks: @tasks.as_json(only: %i[id title notes completed]) }
  end
end
