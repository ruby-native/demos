import { usePage } from "@inertiajs/react"
import { NativeTabs, NativePush } from "@ruby-native/react"
import Navbar from "~/components/Navbar"
import Flash from "~/components/Flash"

// Survives Inertia visits and changes on a full page load, which is how the
// native UI tests tell the two apart.
const pageLoad = Math.random().toString(36).slice(2, 8)

export default function Layout({ children }) {
  const { user_signed_in, nativeApp, test_support } = usePage().props

  return (
    <div className="min-h-screen bg-coffee-50 dark:bg-coffee-900">
      {/* The identity element lives in the entrypoint's resolve wrapper, not
          here: auth pages opt out of this layout and must still carry it. */}
      {user_signed_in && <><NativeTabs /><NativePush /></>}
      <Navbar />
      <div className={`native-inset ${nativeApp ? "" : "pt-14"}`}>
        <Flash />
        <main className="max-w-[480px] mx-auto px-4 pb-8">{children}</main>
        {test_support && <p id="page-load" className="pb-4 text-center text-xs text-coffee-400">{`Page load ${pageLoad}`}</p>}
      </div>
    </div>
  )
}
