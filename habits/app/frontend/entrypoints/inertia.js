import { createApp, h, Fragment } from "vue"
import { createInertiaApp, usePage } from "@inertiajs/vue3"
import Layout from "~/layouts/Layout.vue"
import "~/styles/application.css"

const pages = import.meta.glob("../pages/**/*.vue", { eager: true })

// Identity rides every page from here, not from Layout: a page that opts out
// of Layout must still carry it, or a signed-out page makes sign-out
// invisible to the native apps. Layout arrays nest, so this wraps whatever
// layout the page chose.
const IdentityLayout = {
  setup(_, { slots }) {
    const page = usePage()
    return () => h(Fragment, [
      h("div", { "data-native-identity": page.props.native_identity ?? "", hidden: true }),
      slots.default ? slots.default() : null,
    ])
  },
}

createInertiaApp({
  resolve: (name) => {
    const page = pages[`../pages/${name}.vue`]
    if (!page) throw new Error(`Page not found: ${name}`)
    const existing = page.default.layout || Layout
    const layouts = Array.isArray(existing) ? existing : [existing]
    if (layouts[0] !== IdentityLayout) {
      page.default.layout = [IdentityLayout, ...layouts]
    }
    return page
  },
  setup({ el, App, props, plugin }) {
    createApp({ render: () => h(App, props) })
      .use(plugin)
      .mount(el)
  },
})
