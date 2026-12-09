import { Controller } from "@hotwired/stimulus"

// Filtros de la cronología de la ficha (GL-25, T6.2; 4.6, 4.7; P-96).
// Trabajan solo sobre las filas que el servidor ya mostró con el alcance de
// la cuenta: no piden datos, no tocan la URL ni el resumen. Al cargar,
// muestran los controles (sin JavaScript quedan ocultos) en sus valores
// iniciales, también si el navegador intenta restaurarlos.
export default class extends Controller {
  static targets = ["controls", "status", "signal", "dimension", "clear", "list", "row", "noResults"]

  connect() {
    this.reset()
    this.controlsTarget.hidden = false
    this.apply()
  }

  apply() {
    const status = this.statusTarget.value
    const signal = this.signalTarget.value
    const dimension = this.dimensionTarget.value

    let visible = 0
    this.rowTargets.forEach((row) => {
      const matches = (status === "" || row.dataset.status === status) &&
        (signal === "" || row.dataset.signal === signal) &&
        (dimension === "" || row.dataset.dimension === dimension)
      row.hidden = !matches
      if (matches) visible += 1
    })

    this.clearTarget.hidden = status === "" && signal === "" && dimension === ""
    this.noResultsTarget.hidden = visible > 0
    this.listTarget.hidden = visible === 0
  }

  // «Limpiar filtros» (4.7): vuelve a mostrar toda la cronología.
  clear() {
    this.reset()
    this.apply()
    this.statusTarget.focus()
  }

  reset() {
    this.statusTarget.value = ""
    this.signalTarget.value = ""
    this.dimensionTarget.value = ""
  }
}
