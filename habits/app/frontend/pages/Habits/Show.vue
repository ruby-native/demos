<script setup>
import { Head, Link } from "@inertiajs/vue3"

defineProps({
  habit: Object,
})
</script>

<template>
  <Head :title="habit.name" />
  <div class="px-4 pt-6">
    <div class="flex items-center gap-3">
      <div class="w-4 h-4 rounded-full shrink-0" :style="{ backgroundColor: habit.color }" />
      <h1 class="text-2xl font-bold text-gray-900">{{ habit.name }}</h1>
    </div>
    <p v-if="habit.description" class="mt-2 text-base text-gray-600">{{ habit.description }}</p>
    <p class="mt-4 text-sm text-gray-500">{{ habit.completions_this_week }}x this week</p>

    <Link
      :href="`/habits/${habit.id}/edit`"
      class="mt-8 block w-full text-center bg-indigo-600 text-white rounded-lg px-4 py-2.5 font-medium hover:bg-indigo-700 transition-colors"
    >
      Edit habit
    </Link>
  </div>
</template>
