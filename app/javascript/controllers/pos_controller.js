import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["row", "quantity", "total", "lineTotal"]

  connect() {
    this.update()
  }

  increment(event) {
    const input = this.inputFor(event)
    input.value = Number(input.value || 0) + 1
    this.update()
  }

  decrement(event) {
    const input = this.inputFor(event)
    input.value = Math.max(Number(input.value || 0) - 1, 0)
    this.update()
  }

  update() {
    let total = 0

    this.rowTargets.forEach((row) => {
      const quantity = Number(row.querySelector("[data-pos-target='quantity']").value || 0)
      const price = Number(row.dataset.price)
      const lineTotal = quantity * price
      total += lineTotal
      row.querySelector("[data-pos-target='lineTotal']").textContent = this.format(lineTotal)
    })

    this.totalTarget.textContent = this.format(total)
  }

  inputFor(event) {
    return event.currentTarget.closest("[data-pos-target='row']").querySelector("[data-pos-target='quantity']")
  }

  format(value) {
    return new Intl.NumberFormat("id-ID", {
      style: "currency",
      currency: "IDR",
      maximumFractionDigits: 0
    }).format(value)
  }
}

