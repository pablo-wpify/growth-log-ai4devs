# M608. Implementación de GL-18 (T7.1)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-18` |
| Tipo | implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `967e12d7191c0d2e80a9979205d39923d81041ef7232133a5fbf7d7fbca4edc4` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M608 | 2026-12-06 13:09:24 |

**Numeración:** M608, por posición en la transcripción, con el mismo
procedimiento que M540 a M587 (las notificaciones automáticas de tareas no
se numeran).

## Texto original

````text
Autorizo implementar GL-18, T7.1, según el ticket y el cambio OpenSpec revisados.

Implementá dar de baja y reactivar personas según los criterios 1.6, 1.7 y 1.14, respetando P-74 a P-78: conservar asignaciones y entradas; restaurar al reactivar el acceso de líderes con asignación activa; confirmar solo la baja; sin filtro, auditoría ni migración; usar las rutas decididas. Seguí las tareas de pruebas primero.

No amplíes el alcance a T7.2–T7.4 ni I5. No despliegues. Preservá los cambios existentes de GL-18, del plan y .claude/. No hagas stage, commit ni push. Al terminar, mostrame el diff, el estado de Git y los resultados de las pruebas y validaciones.
````

## Resultado registrado

- **Autorización:** tarea 0.4 completa.
- **Pruebas primero:** `spec/requests/people_status_spec.rb` (13
  ejemplos), `spec/system/people_status_spec.rb` (3) y las rutas nuevas en
  `authorization_coverage_spec.rb` y `route_protection_spec.rb`. Antes de
  implementar fallaron 16 ejemplos por la razón esperada (las rutas no
  existían).
- **Implementación:** rutas `PATCH /administracion/personas/:id/baja` y
  `/reactivar`; acciones `deactivate` y `reactivate` en
  `Administration::PeopleController`, con actualización condicionada al
  estado contrario; «Dar de baja» con `data-turbo-confirm` y «Reactivar»
  sin confirmación; avisos de P-78 y nota de la persona inactiva ampliada.
  Solo cambia `people.active`.
- **Gate:** `bin/bundler-audit update` en código 0 y `bin/ci` en código
  0, con 662 ejemplos y 0 fallas, después de dos corridas en código 1: un
  estilo en la prueba nueva y una dependencia de orden que hacía fallar la
  prueba del foco inicial del login; se resolvió fijando la ventana de la
  prueba de foco de GL-18. La confirmación en la prueba de sistema se
  comprueba reemplazando `window.confirm`. Una prueba de T1.3 falló una
  vez por un nodo obsoleto de Selenium y después pasó; no se modificó.
- **Tareas:** 0.4, 1.1 a 1.5, 2.1 a 2.3, 3.1 y 3.3, con el registro en el
  diseño.
- **Sin hacer:** despliegue, stage ni commit.
