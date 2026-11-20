import { Head, Link } from "@inertiajs/react"
import { NativeNavbar } from "@ruby-native/react"

export default function Show({ customer_id, products }) {
  return (
    <>
      <Head title="Daily Grind Pro" />
      <NativeNavbar title="Daily Grind Pro" />

      <div className="mt-4">
        <div className="p-6 rounded-2xl bg-coffee-800 dark:bg-coffee-200 text-white dark:text-coffee-900 text-center">
          <p className="text-2xl font-bold">Daily Grind Pro</p>
          <p className="text-sm font-medium opacity-80 mt-1">Double points on every order.</p>
        </div>

        <div className="mt-4 space-y-3">
          {products.map((product) => (
            <div key={product.id} className="p-4 rounded-2xl bg-white dark:bg-coffee-800 shadow-sm">
              <div className="flex items-baseline justify-between">
                <span className="font-semibold text-coffee-800 dark:text-coffee-100">{product.name}</span>
                <span data-native-price={product.id} className="text-sm font-medium text-coffee-500 dark:text-coffee-400">
                  {product.price}
                </span>
              </div>
              <button
                data-native-purchase={product.id}
                data-native-customer-id={customer_id}
                data-native-success-path="/rewards"
                className="mt-3 w-full rounded-xl bg-coffee-800 dark:bg-coffee-200 text-white dark:text-coffee-900 font-semibold px-6 py-3"
              >
                {product.cta}
              </button>
            </div>
          ))}
        </div>

        <div className="mt-4 text-center">
          <button
            data-native-restore
            data-native-customer-id={customer_id}
            data-native-success-path="/rewards"
            className="text-sm font-medium text-coffee-700 dark:text-coffee-300"
          >
            Restore purchases
          </button>
        </div>

        <Link href="/rewards" className="block mt-6 text-center text-sm text-coffee-500 dark:text-coffee-400 no-underline">
          &larr; Back to rewards
        </Link>
      </div>
    </>
  )
}
