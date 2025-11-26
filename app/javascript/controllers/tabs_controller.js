import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="tabs"
export default class extends Controller {
  static targets = ["link"]

  connect() {
    this.updateActiveTab()

    // Listen to turbo:frame-load to update tabs after navigation
    document.addEventListener("turbo:frame-load", () => {
      this.updateActiveTab()
    })
  }

  updateActiveTab() {
    const currentPath = window.location.pathname

    this.linkTargets.forEach(link => {
      const linkPath = new URL(link.href).pathname

      if (linkPath === currentPath) {
        // Active state
        link.classList.remove("text-gray-300", "hover:bg-gray-800", "hover:text-white")
        link.classList.add("bg-gray-800", "text-green-400")
      } else {
        // Inactive state
        link.classList.remove("bg-gray-800", "text-green-400")
        link.classList.add("text-gray-300", "hover:bg-gray-800", "hover:text-white")
      }
    })
  }

  navigate(event) {
    // Force update immediately on click
    setTimeout(() => this.updateActiveTab(), 0)
  }
}
