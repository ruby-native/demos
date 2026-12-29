<script setup>
import { Head } from "@inertiajs/vue3"
import TaskForm from "./TaskForm.vue"

const props = defineProps({ task: Object })
</script>

<template>
  <div>
    <Head title="Edit task" />
    <h1 class="mt-6 text-2xl font-bold">Edit task</h1>
    <TaskForm :task="task" :submit-to="`/tasks/${task.id}`" method="patch" />
  </div>
</template>
