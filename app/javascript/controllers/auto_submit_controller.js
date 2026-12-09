import { Controller } from "@hotwired/stimulus"

// Filtros del feed (GL-25, T6.2; 4.6): cada cambio envía el formulario, que
// Turbo dirige al frame de resultados, sin recargar la página. Con
// JavaScript, el botón «Filtrar» se oculta; sin JavaScript queda visible.
export default class extends Controller {
  static targets = ["button"]

  connect() {
    if (this.hasButtonTarget) this.buttonTarget.hidden = true
  }

  submit() {
    this.element.requestSubmit()
  }
}
