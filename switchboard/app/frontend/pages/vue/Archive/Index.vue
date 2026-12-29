<script setup>
import { Head, router } from "@inertiajs/vue3"

defineProps({ tasks: Array })
</script>

<template>
  <div>
    <Head title="Archive" />
    <h1 class="mt-6 text-2xl font-bold">Archive</h1>

    <div class="mt-4 space-y-2">
      <div v-for="task in tasks" :key="task.id" class="flex items-center gap-3 p-3 rounded-xl bg-white dark:bg-stone-900 shadow-sm">
        <span class="flex-1 font-medium line-through text-stone-500">{{ task.title }}</span>
        <button @click="router.patch(`/tasks/${task.id}/complete`)" class="text-sm underline cursor-pointer">Reopen</button>
      </div>
      <p v-if="tasks.length === 0" class="text-sm text-stone-500">Nothing archived yet.</p>
    </div>
  </div>
</template>
