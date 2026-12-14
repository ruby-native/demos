<script>
// Survives Inertia visits and changes on a full page load, which is how the
// native UI tests tell the two apart.
const pageLoad = Math.random().toString(36).slice(2, 8)
</script>

<script setup>
import { usePage } from "@inertiajs/vue3"
import { computed } from "vue"
import { NativeTabs } from "@ruby-native/vue"
import Navbar from "~/components/Navbar.vue"
import Flash from "~/components/Flash.vue"

const page = usePage()
const userSignedIn = computed(() => page.props.user_signed_in)
const testSupport = computed(() => page.props.test_support)
</script>

<template>
  <div class="min-h-screen bg-gray-50">
    <!-- The identity element lives in the entrypoint's IdentityLayout wrapper,
         not here: a page that opts out of this layout must still carry it. -->
    <NativeTabs v-if="userSignedIn" />
    <Navbar />
    <div class="pt-12 native-inset">
      <Flash />
      <main class="max-w-lg mx-auto">
        <slot />
      </main>
      <p v-if="testSupport" id="page-load" class="py-4 text-center text-xs text-gray-400">Page load {{ pageLoad }}</p>
    </div>
  </div>
</template>
