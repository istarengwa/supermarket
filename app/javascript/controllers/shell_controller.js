import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["cartOverlay", "cartSidebar", "adminOverlay", "adminPanel"]
  static values = { cartOpen: Boolean, adminOpen: Boolean }

  connect() {
    this.handleKeydown = this.handleKeydown.bind(this)
    document.addEventListener("keydown", this.handleKeydown)
    this.sync()
  }

  disconnect() {
    document.removeEventListener("keydown", this.handleKeydown)
  }

  openCart(event) {
    event?.preventDefault()
    this.cartOpenValue = true
    this.sync()
  }

  closeCart(event) {
    event?.preventDefault()
    this.cartOpenValue = false
    this.sync()
  }

  openAdmin(event) {
    event?.preventDefault()
    this.adminOpenValue = true
    this.sync()
  }

  closeAdmin(event) {
    event?.preventDefault()
    this.adminOpenValue = false
    this.sync()
  }

  sync() {
    this.toggle(this.hasCartOverlayTarget ? this.cartOverlayTarget : null, "active", this.cartOpenValue)
    this.toggle(this.hasCartSidebarTarget ? this.cartSidebarTarget : null, "active", this.cartOpenValue)
    this.toggle(this.hasAdminOverlayTarget ? this.adminOverlayTarget : null, "active", this.adminOpenValue)
    this.toggle(this.hasAdminPanelTarget ? this.adminPanelTarget : null, "active", this.adminOpenValue)
    document.body.classList.toggle("no-scroll", this.cartOpenValue || this.adminOpenValue)
  }

  handleKeydown(event) {
    if (event.key !== "Escape") return

    this.cartOpenValue = false
    this.adminOpenValue = false
    this.sync()
  }

  toggle(element, className, active) {
    if (!element) return

    element.classList.toggle(className, active)
  }
}
