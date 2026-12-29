import { createInertiaApp } from "@inertiajs/vue3"
import { createApp, h } from "vue"
// Side effect: exposes window.__inertiaRouter for the native bridge.
import "@ruby-native/vue"

const pages = import.meta.glob("../pages/vue/**/*.vue", { eager: true })

createInertiaApp({
  resolve: (name) => {
    const page = pages[`../pages/vue/${name}.vue`]
    if (!page) throw new Error(`Vue page not found: ${name}`)
    return page
  },
  setup({ el, App, props, plugin }) {
    createApp({ render: () => h(App, props) }).use(plugin).mount(el)
  },
})
