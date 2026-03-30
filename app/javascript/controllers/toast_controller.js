import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    requestAnimationFrame(() => this.element.classList.add("show"))
    this.timeout = setTimeout(() => this.dismiss(), 3500)
  }

  disconnect() {
    clearTimeout(this.timeout)
  }

  dismiss() {
    this.element.classList.remove("show")
    setTimeout(() => this.element.remove(), 400)
  }
}
