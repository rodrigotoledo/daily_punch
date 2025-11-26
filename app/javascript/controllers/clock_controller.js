import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="clock"
export default class extends Controller {
  static targets = ["time", "date"]

  connect() {
    this.updateClock()
    this.interval = setInterval(() => {
      this.updateClock()
    }, 1000)
  }

  disconnect() {
    if (this.interval) {
      clearInterval(this.interval)
    }
  }

  updateClock() {
    const now = new Date()

    // Format time: HH:MM:SS
    const hours = String(now.getHours()).padStart(2, '0')
    const minutes = String(now.getMinutes()).padStart(2, '0')
    const seconds = String(now.getSeconds()).padStart(2, '0')
    const timeString = `${hours}:${minutes}:${seconds}`

    // Format date: DD/MM/YYYY
    const day = String(now.getDate()).padStart(2, '0')
    const month = String(now.getMonth() + 1).padStart(2, '0')
    const year = now.getFullYear()
    const dateString = `${day}/${month}/${year}`

    if (this.hasTimeTarget) {
      this.timeTarget.textContent = timeString
    }

    if (this.hasDateTarget) {
      this.dateTarget.textContent = dateString
    }
  }
}
