# M797. Autor sin asignación (GL-24, I5, T5.1)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-24` |
| Tipo | fase documental e implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `96983219126032291b6a82dc0bdb42c1a2b4e4bb4d6cacb20cae7eaf708c5cd9` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M797 | 2026-12-08 21:49:05 |

**Numeración:** M797, por posición en la transcripción, el siguiente
después de M796. Las respuestas de Pablo a las preguntas del asistente
durante este pedido son resultados de una herramienta, no mensajes, y no
se numeran. Se registra en el mismo paso porque el pedido lo indica.

## Texto original

````text
Implementemos I5 / T5.1 del Anexo G.

Antes de empezar, ubicáte en la raíz del checkout existente de Growth Log (/home/pablo/code/ai4devs-entrega-1-pp) y confirmalo con pwd y git rev-parse --show-toplevel. Leé las instrucciones del repo y revisá git status y los diffs para conservar cualquier cambio existente.

Leé el texto exacto de I5/T5.1 en anexos/anexo-g-plan-incremental.md, sus criterios de aceptación y dependencias. Revisá el comportamiento actual y los cambios previos relacionados. Implementá únicamente el alcance de T5.1, que el plan describe como «autor sin asignación». No avances I6 ni otros incrementos y no supongas reglas que el Anexo G no establezca; si encontrás una ambigüedad que cambie el comportamiento, detenete y explicala.

Seguí el flujo SDD del repo: crea el cambio OpenSpec y ticket que correspondan, implementá el comportamiento con pruebas y actualizá solo las tareas y referencias necesarias del plan. Elegí un ID GL libre después de revisar el repositorio y el historial. Registrá este pedido según la convención de prompts, verificando fuente, número, hora y hash; no incluyas informes del asistente ni datos personales.

Corré las pruebas afectadas, bin/ci y las validaciones OpenSpec aplicables. Informá el alcance implementado, archivos, resultados y pendientes.

No hagas stage, commit, push, deploy ni cambios en Render. No toques .claude/.
````

## Resultado registrado

- **Fuente revisada:** I5 y T5.1 del Anexo G (criterios 1.9, 3.10, 4.14 y
  5.12; PT-11). Las decisiones bloqueantes ya estaban en el Anexo C (datos
  mínimos de AM-1; motivo opcional, fijado en P-81 como revocación sin
  motivo). El detalle y la revocación sin asignación ya existían (GL-06,
  GL-19); faltaba el listado.
- **Ambigüedad detenida:** dónde mostrar la lista, si incluir personas
  inactivas y qué texto mostrar. El asistente preguntó antes de
  implementar, y Pablo eligió las opciones recomendadas: sección en
  «Personas», solo asignación terminada y contexto recortado (P-92 a
  P-94).
- **SDD:** ID GL-24 verificado como libre; ticket; cambio
  `gl-24-autor-sin-asignacion`, con un requisito nuevo en
  `people-browsing` y «Detalle sin acceso a la ficha» modificado en
  `feedback-capture`; diseño y tareas; GL-24 en el plan (fila 12, I5,
  sección 5.10, punto 15, «ID elegidos», autorizaciones y nota).
- **Pruebas primero:** 7 ejemplos en
  `spec/requests/people_unassigned_entries_spec.rb`; 4 fallaron antes de
  implementar porque la sección no existía.
- **Código:** `PeopleController#load_unassigned_entries`, la sección en
  `app/views/people/index.html.erb` y su estilo. Sin asignaciones
  terminadas no se consultan entradas, y el conteo de «Personas» sigue en
  una sola consulta (GL-14).
- **Verificación local:** 113 ejemplos afectados en verde; `bin/ci` en
  código 1 en la primera corrida por 2 pruebas existentes que exigían que
  «Personas» no contuviera el nombre de la persona (ajustadas al listado
  de asignadas) y en código 0 en la segunda, con 753 ejemplos y 0 fallos;
  `openspec validate --all --strict` en 25 de 25.
- **Sin hacer:** conformidad visual, stage, commit, push, deploy ni
  cambios en Render.
