# M798. Captura de la sección y registro de M796

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-24` |
| Tipo | verificación visual: captura, y registro de prompts |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `1c1b02b6199e889f5bb480c55ef57d6dab1526c1c7f86dec57261fb578e506e8` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M798 | 2026-12-08 22:03:42 |

**Numeración:** M798, por posición en la transcripción, el siguiente
después de M797. Se registra en M799.

## Texto original

````text
Avancemos con el cierre visual y documental de GL-24 en una sola pasada, sin volver a consultar decisiones ya tomadas.

Confirmá la raíz del checkout y revisá git status para conservar todos los cambios existentes.

1. Generá una captura real de Chrome de «Personas» que muestre la sección «Entradas sobre personas que ya no acompañás» con una fila representativa. Usá solo datos ficticios en una base local de prueba o descartable. La fila debe permitir revisar nombre, fecha, estado y contexto; no muestres correos, contraseñas ni datos reales. Guardá el PNG en ~/Descargas/gl-24-entradas-sin-asignacion.png y verificá que se lea bien. No copies la imagen al repositorio.
2. Registrá M796 desde la transcripción, verificando número, hora, texto y SHA-256 contra la fuente. Actualizá el README de GL-24 y prompts.md según la convención; no registres informes del asistente ni inventes datos.
3. Dejá la tarea 3.2 pendiente hasta que Pablo revise la captura. No cambies las decisiones P-92 a P-94.
4. Corré git diff --check, openspec validate --all --strict y la verificación documental de enlaces. No repitas bin/ci, que ya pasó con 753 ejemplos y 0 fallos.

Dejá todo sin stage. No hagas commit, push ni deploy. Al final, entregá la captura y un único resumen con los archivos y verificaciones.
````

## Resultado registrado

- **Captura real:** una prueba de sistema fuera del repositorio, con
  Chrome sin interfaz y datos ficticios en la base de pruebas, guardó
  «Personas» en `/home/pablo/Descargas/gl-24-entradas-sin-asignacion.png` (1280 × 757 px):
  la persona asignada y la sección con dos filas, una lista compartida con
  el contexto recortado y un borrador. La prueba comprobó que no hubiera
  correos.
- **Registro:** M796 en la etapa «Estado de la entrega final», donde están
  M793 a M795, con su README, el de GL-24 y `prompts.md`.
- **GL-24:** la tarea 3.2 quedó pendiente de la revisión de Pablo, con la
  captura anotada en las tareas y el diseño.
- **Verificación:** `git diff --check` en código 0, `openspec validate
  --all --strict` en 25 de 25 y enlaces locales sin roturas.
- **Sin hacer:** stage, commit, push ni deploy.
