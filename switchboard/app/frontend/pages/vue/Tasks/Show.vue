<script setup>
import { Head, Link, router } from "@inertiajs/vue3"

defineProps({ task: Object })
</script>

<template>
  <div>
    <Head :title="task.title" />
    <h1 class="mt-6 text-2xl font-bold">{{ task.title }}</h1>
    <p class="mt-2 text-stone-600 dark:text-stone-400">{{ task.notes || "No notes." }}</p>

    <div class="mt-6 flex gap-3">
      <button
        @click="router.patch(`/tasks/${task.id}/complete`)"
        class="rounded-xl bg-stone-900 text-white dark:bg-stone-100 dark:text-stone-900 font-semibold px-5 py-3 cursor-pointer"
      >
        {{ task.completed ? "Reopen" : "Complete" }}
      </button>
      <Link
        :href="`/tasks/${task.id}/edit`"
        data-native-context="modal"
        class="rounded-xl border border-stone-300 dark:border-stone-700 font-semibold px-5 py-3 no-underline"
      >
        Edit
      </Link>
      <button
        @click="router.delete(`/tasks/${task.id}`)"
        class="rounded-xl border border-red-300 text-red-700 dark:text-red-400 font-semibold px-5 py-3 cursor-pointer"
      >
        Delete
      </button>
    </div>
  </div>
</template>
