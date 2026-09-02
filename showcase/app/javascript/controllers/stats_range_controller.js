import { Controller } from "@hotwired/stimulus"

// Cross-fades the "This year" / "All time" stats panels in place. The native
// nav bar segments reach this through `click:` selectors on the web buttons, so
// switching ranges animates instead of re-fetching a near-identical page.
export default class extends Controller {
  static targets = ["panel", "tab"]

  select({ params: { range } }) {
    this.panelTargets.forEach((panel) => {
      const active = panel.dataset.range === range
      panel.classList.toggle("opacity-0", !active)
      panel.classList.toggle("translate-y-1", !active)
      panel.classList.toggle("pointer-events-none", !active)
      panel.inert = !active
    })

    this.tabTargets.forEach((tab) => {
      const active = tab.dataset.range === range
      tab.classList.toggle("bg-stone-900", active)
      tab.classList.toggle("text-white", active)
      tab.classList.toggle("text-stone-600", !active)
    })

    document.querySelectorAll("[data-native-segment]").forEach((segment) => {
      const selected = segment.getAttribute("data-native-click") === `#range-${range}`
      segment.toggleAttribute("data-native-selected", selected)
    })

    // Android's segmented buttons take their selection only from a signal
    // report, and the bridge observes childList, so the attribute flip above
    // reports nothing on its own and the control would stay on the old segment.
    // iOS moves the selection itself on tap and just re-reads the same value.
    window.RubyNative?.checkNow?.()
  }
}
