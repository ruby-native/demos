import { createInertiaApp } from "@inertiajs/react"
import { createRoot } from "react-dom/client"
import Layout from "~/layouts/Layout"
import "~/styles/application.css"

const pages = import.meta.glob("../pages/**/*.jsx", { eager: true })

createInertiaApp({
  resolve: (name) => {
    const page = pages[`../pages/${name}.jsx`]
    if (!page) throw new Error(`Page not found: ${name}`)
    // Identity rides every page from here, not from Layout: the auth and
    // landing pages opt out of Layout, and a signed-out page missing the
    // element makes sign-out invisible to the native apps.
    if (!page.default.layout?.__withIdentity) {
      const layout = page.default.layout || ((page) => <Layout>{page}</Layout>)
      const wrapped = (page) => (
        <>
          <div data-native-identity={page.props.native_identity ?? ""} hidden />
          {layout(page)}
        </>
      )
      wrapped.__withIdentity = true
      page.default.layout = wrapped
    }
    return page
  },
  setup({ el, App, props }) {
    createRoot(el).render(<App {...props} />)
  },
})
