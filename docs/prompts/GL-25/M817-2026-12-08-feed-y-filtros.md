# M817. Feed y filtros (GL-25, I6, T6.1 y T6.2)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-25` |
| Tipo | fase documental e implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `e08a25fbe5cb8851a9ba517ecfa6e83ef017529a89b269ce7235f5c9f93578fe` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M817 | 2026-12-08 23:26:36 |

**Numeración:** M817, por posición en la transcripción, el siguiente
después de M816. Las respuestas de Pablo a la consulta del asistente son
resultados de una herramienta, no mensajes, y no se numeran. Se registra
en el mismo paso porque el pedido lo indica.

## Texto original

````text
Implementemos I6 del Anexo G: T6.1 (feed) y T6.2 (filtros).

Ubicate en /home/pablo/code/ai4devs-entrega-1-pp y confirmá la raíz con pwd y git rev-parse --show-toplevel. Leé las instrucciones del repo y verificá git status y los diffs; conservá todo lo existente. La base esperada es feature/entrega-final-pp en e7f8e73, pero detenete si el estado real difiere de forma inesperada.

Leé el texto exacto de T6.1 y T6.2, sus criterios, dependencias y decisiones ya tomadas. Revisá el comportamiento actual. Implementá solo I6, sin avanzar I7–I9. Elegí el siguiente ID GL libre comprobándolo en los archivos y el historial; no supongas el número.

Seguí el flujo SDD: cambio OpenSpec, ticket, implementación y pruebas, actualizaciones mínimas del plan y registro de este pedido según la convención. Para evitar vueltas, resolvé con los patrones existentes las decisiones ya cubiertas; si queda una ambigüedad que cambie significativamente el alcance, reuní todas las preguntas necesarias en una sola consulta antes de editar.

Corré las pruebas afectadas, bin/ci y openspec validate --all --strict. Si el cambio incluye interfaz, prepará una captura real con datos ficticios y guardala en ~/Descargas para revisión; no la copies al repo ni marques la conformidad visual completa antes de la revisión.

No hagas stage, commit, push ni deploy; no toques Render ni .claude/. Al final, informá alcance, archivos, verificaciones, decisiones tomadas y pendientes.
````

## Resultado registrado

- **Fuente revisada:** I6, T6.1 y T6.2 del Anexo G, criterios 4.6, 4.7,
  4.11, 5.1 a 5.5, 5.7, 5.8 y 5.10, el mock 4 y la sección 7.6 del diseño
  de GL-13. Las specs vigentes prohibían el feed, los filtros de entradas
  y el destino «Feedback».
- **Una sola consulta antes de editar:** filtros por origen y persona,
  alcance de los filtros de la ficha y tamaño de página. Pablo eligió las
  opciones recomendadas (P-95 a P-97).
- **SDD:** ID GL-25 verificado como libre; ticket; cambio
  `gl-25-feed-y-filtros`, con la capability nueva `feedback-feed` y
  cambios en `people-browsing` y `visual-language`; diseño y tareas; GL-25
  en el plan (fila 13, I6, sección 5.11, punto 16, «ID elegidos»,
  autorizaciones y nota).
- **Pruebas primero:** 16 ejemplos de peticiones y 2 de sistema; las 18
  fallaron antes de implementar porque la ruta no existía. Cobertura de
  rutas y autorización con `/feedback`.
- **Código:** ruta `/feedback`, política, controlador y vista del feed
  (filtros en el servidor dentro de un Turbo Frame, 20 por página),
  destino «Feedback» en la cabecera, filtros de la cronología de la ficha
  en el navegador y estilos, incluida la cabecera angosta con dos y tres
  destinos.
- **Verificación local:** `bin/ci` final en código 0, con 773 ejemplos y 0
  fallos; antes, 6 pruebas existentes ajustadas o resueltas (cabecera sin
  «Feedback», cabecera angosta y recorrido con Tab), y una falla
  intermitente conocida que pasó 3 de 3 veces aislada. `openspec validate
  --all --strict` en 25 de 25.
- **Capturas reales:** `/home/pablo/Descargas/gl-25-feed.png` y
  `/home/pablo/Descargas/gl-25-ficha-filtros.png`, con datos ficticios y
  fuera del repositorio. La primera versión mostraba los selectores con el
  estilo nativo; se les dio el campo de 44 px de «Personas» y se
  regeneraron.
- **Sin hacer:** conformidad visual, stage, commit, push, deploy ni
  cambios en Render.
