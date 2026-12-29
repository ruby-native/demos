import { useForm } from "@inertiajs/react"

export default function TaskForm({ task, submitTo, method }) {
  const { data, setData, submit, processing, errors } = useForm({
    title: task?.title || "",
    notes: task?.notes || "",
  })

  function handleSubmit(e) {
    e.preventDefault()
    submit(method, submitTo)
  }

  return (
    <form onSubmit={handleSubmit}>
      {errors.title && <p className="mt-4 p-3 rounded-lg bg-red-100 text-red-800 text-sm">Title {errors.title}</p>}

      <div className="mt-4 space-y-4">
        <input
          type="text"
          value={data.title}
          onChange={(e) => setData("title", e.target.value)}
          placeholder="Title"
          className="w-full rounded-xl border border-stone-300 dark:border-stone-700 bg-transparent p-3"
        />
        <textarea
          value={data.notes}
          onChange={(e) => setData("notes", e.target.value)}
          placeholder="Notes"
          rows={4}
          className="w-full rounded-xl border border-stone-300 dark:border-stone-700 bg-transparent p-3"
        />
        <button
          type="submit"
          disabled={processing}
          className="w-full rounded-xl bg-stone-900 text-white dark:bg-stone-100 dark:text-stone-900 font-semibold py-3 cursor-pointer disabled:opacity-60"
        >
          {processing ? "Saving…" : "Save"}
        </button>
      </div>
    </form>
  )
}
