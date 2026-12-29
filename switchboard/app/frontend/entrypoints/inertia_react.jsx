import { createInertiaApp } from "@inertiajs/react"
import { createRoot } from "react-dom/client"
// Side effect: exposes window.__inertiaRouter for the native bridge.
import "@ruby-native/react"

const pages = import.meta.glob("../pages/react/**/*.jsx", { eager: true })

createInertiaApp({
  resolve: (name) => {
    const page = pages[`../pages/react/${name}.jsx`]
    if (!page) throw new Error(`React page not found: ${name}`)
    return page
  },
  setup({ el, App, props }) {
    createRoot(el).render(<App {...props} />)
  },
})
