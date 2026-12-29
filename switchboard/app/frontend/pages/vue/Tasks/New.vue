<script setup>
import { Head } from "@inertiajs/vue3"
import TaskForm from "./TaskForm.vue"
</script>

<template>
  <div>
    <Head title="New task" />
    <h1 class="mt-6 text-2xl font-bold">New task</h1>
    <TaskForm submit-to="/tasks" method="post" />
  </div>
</template>
