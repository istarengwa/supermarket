// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

window.addEventListener("load", () => {
  if (!("serviceWorker" in navigator)) return

  navigator.serviceWorker.register("/service-worker.js")
})
