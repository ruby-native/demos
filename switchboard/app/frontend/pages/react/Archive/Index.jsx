import { Head, router } from "@inertiajs/react"

export default function Index({ tasks }) {
  return (
    <div>
      <Head title="Archive" />
      <h1 className="mt-6 text-2xl font-bold">Archive</h1>

      <div className="mt-4 space-y-2">
        {tasks.map((task) => (
          <div key={task.id} className="flex items-center gap-3 p-3 rounded-xl bg-white dark:bg-stone-900 shadow-sm">
            <span className="flex-1 font-medium line-through text-stone-500">{task.title}</span>
            <button onClick={() => router.patch(`/tasks/${task.id}/complete`)} className="text-sm underline cursor-pointer">
              Reopen
            </button>
          </div>
        ))}
        {tasks.length === 0 && <p className="text-sm text-stone-500">Nothing archived yet.</p>}
      </div>
    </div>
  )
}
