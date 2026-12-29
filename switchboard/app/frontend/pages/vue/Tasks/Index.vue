<script setup>
import { Head, Link, router } from "@inertiajs/vue3"

defineProps({ tasks: Array })
</script>

<template>
  <div>
    <Head title="Tasks" />
    <h1 class="mt-6 text-2xl font-bold">Tasks</h1>

    <div class="mt-4 space-y-2">
      <div v-for="task in tasks" :key="task.id" class="flex items-center gap-3 p-3 rounded-xl bg-white dark:bg-stone-900 shadow-sm">
        <button
          @click="router.patch(`/tasks/${task.id}/complete`)"
          class="w-8 h-8 rounded-full border cursor-pointer"
          :class="task.completed ? 'bg-green-600 border-green-600 text-white' : 'border-stone-300 dark:border-stone-600 text-transparent'"
        >
          ✓
        </button>
        <Link :href="`/tasks/${task.id}`" class="flex-1 no-underline font-medium">{{ task.title }}</Link>
        <Link :href="`/tasks/${task.id}/edit`" data-native-context="modal" class="text-sm underline">Edit</Link>
      </div>
      <p v-if="tasks.length === 0" class="text-sm text-stone-500">No tasks yet.</p>
    </div>

    <Link
      href="/tasks/new"
      data-native-context="modal"
      class="mt-6 inline-block rounded-xl bg-stone-900 text-white dark:bg-stone-100 dark:text-stone-900 font-semibold px-5 py-3 no-underline"
    >
      New task
    </Link>
  </div>
</template>
