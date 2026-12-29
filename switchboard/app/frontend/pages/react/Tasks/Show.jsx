import { Head, Link, router } from "@inertiajs/react"

export default function Show({ task }) {
  return (
    <div>
      <Head title={task.title} />
      <h1 className="mt-6 text-2xl font-bold">{task.title}</h1>
      <p className="mt-2 text-stone-600 dark:text-stone-400">{task.notes || "No notes."}</p>

      <div className="mt-6 flex gap-3">
        <button
          onClick={() => router.patch(`/tasks/${task.id}/complete`)}
          className="rounded-xl bg-stone-900 text-white dark:bg-stone-100 dark:text-stone-900 font-semibold px-5 py-3 cursor-pointer"
        >
          {task.completed ? "Reopen" : "Complete"}
        </button>
        <Link
          href={`/tasks/${task.id}/edit`}
          data-native-context="modal"
          className="rounded-xl border border-stone-300 dark:border-stone-700 font-semibold px-5 py-3 no-underline"
        >
          Edit
        </Link>
        <button
          onClick={() => router.delete(`/tasks/${task.id}`)}
          className="rounded-xl border border-red-300 text-red-700 dark:text-red-400 font-semibold px-5 py-3 cursor-pointer"
        >
          Delete
        </button>
      </div>
    </div>
  )
}
