class TasksController < ApplicationController
  def index
    @tasks = Task.active
    render_stack props: { tasks: @tasks.as_json(only: %i[id title notes completed]) }
  end

  def show
    @task = Task.find(params[:id])
    render_stack props: { task: task_props(@task) }
  end

  def new
    @task = Task.new
    render_stack
  end

  def edit
    @task = Task.find(params[:id])
    render_stack props: { task: task_props(@task) }
  end

  def create
    @task = Task.new(task_params)
    if @task.save
      redirect_to tasks_path, notice: "Task created"
    else
      render_stack_invalid @task.errors, template: :new, path: new_task_path
    end
  end

  def update
    @task = Task.find(params[:id])
    if @task.update(task_params)
      redirect_to task_path(@task), notice: "Task updated"
    else
      render_stack_invalid @task.errors, template: :edit, path: edit_task_path(@task)
    end
  end

  def destroy
    Task.find(params[:id]).destroy!
    redirect_to tasks_path, notice: "Task deleted"
  end

  def complete
    task = Task.find(params[:id])
    task.update!(completed: !task.completed)
    redirect_back fallback_location: tasks_path
  end

  private

  def task_props(task)
    task.as_json(only: %i[id title notes completed])
  end

  # Rails forms nest under task:, Inertia's useForm posts flat. Accept both.
  def task_params
    if params[:task]
      params.require(:task).permit(:title, :notes)
    else
      params.permit(:title, :notes)
    end
  end
end
