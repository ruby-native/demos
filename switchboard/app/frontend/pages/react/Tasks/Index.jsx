import { Head, Link, router } from "@inertiajs/react"

export default function Index({ tasks }) {
  return (
    <div>
      <Head title="Tasks" />
      <h1 className="mt-6 text-2xl font-bold">Tasks</h1>

      <div className="mt-4 space-y-2">
        {tasks.map((task) => (
          <div key={task.id} className="flex items-center gap-3 p-3 rounded-xl bg-white dark:bg-stone-900 shadow-sm">
            <button
              onClick={() => router.patch(`/tasks/${task.id}/complete`)}
              className={`w-8 h-8 rounded-full border cursor-pointer ${task.completed ? "bg-green-600 border-green-600 text-white" : "border-stone-300 dark:border-stone-600 text-transparent"}`}
            >
              ✓
            </button>
            <Link href={`/tasks/${task.id}`} className="flex-1 no-underline font-medium">{task.title}</Link>
            <Link href={`/tasks/${task.id}/edit`} data-native-context="modal" className="text-sm underline">Edit</Link>
          </div>
        ))}
        {tasks.length === 0 && <p className="text-sm text-stone-500">No tasks yet.</p>}
      </div>

      <Link
        href="/tasks/new"
        data-native-context="modal"
        className="mt-6 inline-block rounded-xl bg-stone-900 text-white dark:bg-stone-100 dark:text-stone-900 font-semibold px-5 py-3 no-underline"
      >
        New task
      </Link>
    </div>
  )
}
