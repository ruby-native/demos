import { Head } from "@inertiajs/react"
import TaskForm from "./TaskForm"

export default function Edit({ task }) {
  return (
    <div>
      <Head title="Edit task" />
      <h1 className="mt-6 text-2xl font-bold">Edit task</h1>
      <TaskForm task={task} submitTo={`/tasks/${task.id}`} method="patch" />
    </div>
  )
}
