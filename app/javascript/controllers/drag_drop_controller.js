import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "label", "progress"]

  connect() {
    this.dragCounter = 0
  }

  pick() {
    this.inputTarget.click()
  }

  choose() {
    if (this.inputTarget.files?.length) {
      this.labelTarget.textContent = this.inputTarget.files[0].name
      this.simulateProgress()
      this.submitForm()
    }
  }

  dragover(event) {
    event.preventDefault()
  }

  dragenter(event) {
    event.preventDefault()
    this.dragCounter++
    this.element.classList.add("ring-2", "ring-blue-500")
  }

  dragleave(event) {
    event.preventDefault()
    this.dragCounter = Math.max(0, this.dragCounter - 1)
    if (this.dragCounter === 0) this.element.classList.remove("ring-2", "ring-blue-500")
  }

  drop(event) {
    event.preventDefault()
    this.dragCounter = 0
    this.element.classList.remove("ring-2", "ring-blue-500")
    const files = event.dataTransfer?.files
    if (files && files.length) {
      this.inputTarget.files = files
      this.labelTarget.textContent = files[0].name
      this.simulateProgress()
      this.submitForm()
    }
  }

  simulateProgress() {
    // Optional: simple fake progress for UX
    let p = 0
    this.progressTarget.style.width = "0%"
    const id = setInterval(() => {
      p = Math.min(95, p + Math.random() * 12)
      this.progressTarget.style.width = `${p}%`
    }, 150)
    this.element.addEventListener("turbo:submit-end", () => clearInterval(id), { once: true })
  }

  submitForm() {
    const form = this.element.closest("form")
    if (form && typeof form.requestSubmit === "function") {
      form.requestSubmit()
    } else if (form) {
      form.submit()
    }
  }
}


