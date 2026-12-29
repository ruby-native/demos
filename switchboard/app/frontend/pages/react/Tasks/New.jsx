import { Head } from "@inertiajs/react"
import TaskForm from "./TaskForm"

export default function New() {
  return (
    <div>
      <Head title="New task" />
      <h1 className="mt-6 text-2xl font-bold">New task</h1>
      <TaskForm submitTo="/tasks" method="post" />
    </div>
  )
}
