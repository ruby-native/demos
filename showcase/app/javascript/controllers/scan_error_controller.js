import { Controller } from "@hotwired/stimulus"

// The bridge dispatches ruby-native:scan for every scan, so a failed one can say why instead of doing nothing.
export default class extends Controller {
  static values = {
    unsupported: { type: String, default: "Scanning isn't available in this build. Search by title instead." },
    denied: { type: String, default: "Camera access is off for Shelf. Turn it on in Settings, or search by title." }
  }

  connect() {
    this.show = this.show.bind(this)
    document.addEventListener("ruby-native:scan", this.show)
  }

  disconnect() {
    document.removeEventListener("ruby-native:scan", this.show)
  }

  show({ detail }) {
    const failed = detail?.status === "error"
    this.element.textContent = failed ? (detail.reason === "denied" ? this.deniedValue : this.unsupportedValue) : ""
    this.element.hidden = !failed
  }
}
