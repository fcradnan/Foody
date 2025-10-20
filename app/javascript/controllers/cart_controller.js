import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="cart"
export default class extends Controller {
  static targets = ["input", "subtotal"]
  static values = { dishId: Number, price: Number }

  updateQuantity(event) {
    event.preventDefault()
    const dishId = this.dishIdValue || parseInt(this.element.dataset.dishId, 10)
    const quantity = parseInt(this.inputTarget.value, 10)

    if (!dishId || !quantity || quantity < 1) return

    const tokenEl = document.querySelector('meta[name="csrf-token"]')
    const csrfToken = tokenEl ? tokenEl.getAttribute('content') : null

    fetch(`/cart/update_quantity?dish_id=${dishId}&quantity=${quantity}`, {
      headers: {
        'Accept': 'application/json',
        'X-Requested-With': 'XMLHttpRequest',
        ...(csrfToken ? { 'X-CSRF-Token': csrfToken } : {})
      }
    })
      .then(response => response.json())
      .then(data => {
        if (data.success) {
          // Update subtotal cell for this row
          if (this.hasSubtotalTarget) {
            this.subtotalTarget.textContent = 'Rs' + (data.subtotal).toFixed(2)
          }
          // Update cart total at footer if present
          const totalEl = document.querySelector('.cart-total')
          if (totalEl) {
            totalEl.textContent = (data.total).toFixed(2)
          }
        }
      })
      .catch(error => console.error('Quantity update error:', error))
  }
}