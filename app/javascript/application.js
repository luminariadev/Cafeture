const formatRupiah = (value) => {
  return new Intl.NumberFormat("id-ID", {
    style: "currency",
    currency: "IDR",
    maximumFractionDigits: 0
  }).format(value)
}

const updatePosTotal = (form) => {
  if (!form) return

  let total = 0

  form.querySelectorAll("[data-pos-row]").forEach((row) => {
    const input = row.querySelector("[data-pos-quantity]")
    const lineTotalElement = row.querySelector("[data-pos-line-total]")
    if (!input || !lineTotalElement) return

    const price = Number(row.dataset.price || 0)
    const quantity = Math.max(Number(input.value || 0), 0)
    const lineTotal = price * quantity

    input.value = quantity
    total += lineTotal
    lineTotalElement.textContent = formatRupiah(lineTotal)
  })

  const totalElement = form.querySelector("[data-pos-total]")
  if (totalElement) totalElement.textContent = formatRupiah(total)
}

document.addEventListener("click", (event) => {
  const button = event.target.closest("[data-pos-step]")
  if (!button) return

  const row = button.closest("[data-pos-row]")
  const form = button.closest("[data-pos-form]")
  if (!row || !form) return

  const input = row.querySelector("[data-pos-quantity]")
  if (!input) return

  const step = Number(button.dataset.posStep)
  const max = Number(input.max || 999)
  const nextValue = Math.min(Math.max(Number(input.value || 0) + step, 0), max)

  input.value = nextValue
  updatePosTotal(form)
})

document.addEventListener("input", (event) => {
  if (!event.target.matches("[data-pos-quantity]")) return

  updatePosTotal(event.target.closest("[data-pos-form]"))
})

document.addEventListener("click", (event) => {
  if (!event.target.matches("[data-print-receipt]")) return

  window.print()
})

const bootPos = () => {
  document.querySelectorAll("[data-pos-form]").forEach(updatePosTotal)
}

document.addEventListener("DOMContentLoaded", bootPos)
window.addEventListener("pageshow", bootPos)

if ("serviceWorker" in navigator) {
  window.addEventListener("load", () => {
    navigator.serviceWorker.register("/service-worker.js")
  })
}
