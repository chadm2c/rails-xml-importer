import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["field"]

  connect() {
    this.submit = this.debounce(this.submitNow.bind(this), 250)
  }

  submitNow() {
    // Find the closest form and submit it via Turbo
    const form = this.element.closest("form") || this.element
    if (form && typeof form.requestSubmit === "function") {
      form.requestSubmit()
    } else if (form) {
      form.submit()
    }
  }

  debounce(fn, delay) {
    let id
    return (...args) => {
      clearTimeout(id)
      id = setTimeout(() => fn(...args), delay)
    }
  }
}



