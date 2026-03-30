import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "panel"]
  static values = { active: String }

  connect() {
    this.sync()
  }

  show(event) {
    this.activeValue = event.currentTarget.dataset.tabsTabValue
    this.sync()
  }

  sync() {
    this.buttonTargets.forEach((button) => {
      button.classList.toggle("active", button.dataset.tabsTabValue === this.activeValue)
    })

    this.panelTargets.forEach((panel) => {
      panel.classList.toggle("active", panel.dataset.tabsPanelValue === this.activeValue)
    })
  }
}
