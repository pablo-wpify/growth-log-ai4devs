# Proposal

> **Implementado y verificado en local, sin commit (08/12/2026).** Pedido
> por Pablo; P-95 a P-97 decididas por Pablo; conformidad visual a 1280 px
> (M819). Fuente:
> `docs/tickets/GL-25-feed-y-filtros.md`.

## Why

I6 del Anexo G (T6.1 y T6.2) completa el flujo principal: el líder
recorre en «Feedback» todo lo que puede ver y filtra el feed y la ficha.
Las specs vigentes prohíben hoy el feed, los filtros de entradas y el
destino «Feedback» en la cabecera, porque no existían.

## What Changes

- Ruta `/feedback` y destino «Feedback» en la cabecera.
- Feed con las entradas visibles (propias y compartidas vigentes), más
  recientes primero y solo listas por defecto; filtros por estado, señal
  y dimensión en el servidor, mostrados sin recargar la página (Turbo
  Frame); 20 por página, con los filtros conservados (P-95, P-97).
- Filtros de la cronología de la ficha en el navegador, sin tocar el
  resumen (P-96).

## Capabilities

### New Capabilities

- `feedback-feed`: feed de entradas visibles, orden, filtros, paginación,
  filas y estados vacíos.

### Modified Capabilities

- `people-browsing`: «Navegación con sesión» suma «Feedback»; «Solo
  lectura y sin funciones inexistentes» admite los filtros de la ficha;
  requisito nuevo «Filtros de la cronología de la ficha».
- `visual-language`: «Cabecera superior» muestra «Feedback».

## Impact

- `config/routes.rb`, `app/controllers/feed_controller.rb`,
  `app/policies/feedback_entry_policy.rb`, `app/views/feed/index.html.erb`,
  `app/views/layouts/application.html.erb`,
  `app/views/people/show.html.erb`, dos controladores de Stimulus y la hoja
  de estilos.
- Pruebas de peticiones, de sistema y de cobertura de autorización.
