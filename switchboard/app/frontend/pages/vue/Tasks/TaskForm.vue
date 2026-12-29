<script setup>
import { useForm } from "@inertiajs/vue3"

const props = defineProps({
  task: { type: Object, default: null },
  submitTo: String,
  method: String,
})

const form = useForm({
  title: props.task?.title || "",
  notes: props.task?.notes || "",
})

function submit() {
  form.submit(props.method, props.submitTo)
}
</script>

<template>
  <form @submit.prevent="submit">
    <p v-if="form.errors.title" class="mt-4 p-3 rounded-lg bg-red-100 text-red-800 text-sm">Title {{ form.errors.title }}</p>

    <div class="mt-4 space-y-4">
      <input
        type="text"
        v-model="form.title"
        placeholder="Title"
        class="w-full rounded-xl border border-stone-300 dark:border-stone-700 bg-transparent p-3"
      >
      <textarea
        v-model="form.notes"
        placeholder="Notes"
        rows="4"
        class="w-full rounded-xl border border-stone-300 dark:border-stone-700 bg-transparent p-3"
      ></textarea>
      <button
        type="submit"
        :disabled="form.processing"
        class="w-full rounded-xl bg-stone-900 text-white dark:bg-stone-100 dark:text-stone-900 font-semibold py-3 cursor-pointer disabled:opacity-60"
      >
        {{ form.processing ? "Saving…" : "Save" }}
      </button>
    </div>
  </form>
</template>
