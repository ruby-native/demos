// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

// iOS Safari applies :active only after a long hold unless the document has a
// touch listener. In the app the bridge registers one; this covers the browser.
document.addEventListener("touchstart", () => {}, { passive: true })
