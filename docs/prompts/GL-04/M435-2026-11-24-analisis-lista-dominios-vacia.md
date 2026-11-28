# M435. Análisis de la lista de dominios vacía en T1.2 de GL-04

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | fase documental (SDD): análisis sin ediciones |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `1aaecea320d1af891735ecc957704b944ab05c0522ba2dea612f7165889e557d` |
| Fecha y hora (UTC) | 2026-11-24 22:14:56 |

## Texto original

````text
Revisá el caso de una lista de dominios permitidos vacía en el SDD de T1.2. No edites archivos todavía.

Contrastá estas reglas vigentes:
- P-67: sin dominios configurados no se envían invitaciones.
- P-67/P-70: cuando un dominio sale de la lista, sus invitaciones pendientes se revocan permanentemente.

Explicá qué ocurre si la lista queda vacía:
A. Se interpreta como cero dominios permitidos y, al reconciliar, se revocan todas las invitaciones pendientes.
B. Se interpreta como configuración inválida: se bloquean las operaciones sin reconciliar ni revocar; una eliminación intencional de todos los dominios requiere otro mecanismo explícito.

Para cada alternativa, detallá el efecto de un error de configuración y qué ocurre si después se restablece la lista. Verificá también si el mecanismo actual puede distinguir una eliminación intencional de una variable vacía accidental; no lo des por hecho.

Recomendá una alternativa desde seguridad y operación, indicando cualquier cambio necesario en P-67/P-70, los deltas, tareas y procedimiento de Render. Dejá la decisión pendiente de Pablo y no marques tareas como completadas. No implementes código, no corras pruebas ni hagas stage, commit, push o archive. Conservá intactos M403, M427 y `.claude/`.
````

## Resultado registrado

- **Sin ediciones:** el pedido prohibía editar archivos, así que este
  registro se creó en M436, cuando Pablo autorizó editar y eligió numerar
  por posición (M435 y M436).
- **Comprobado:** el mecanismo de M434 no distinguía un vaciado
  intencional de uno accidental. Ausente, vacía y solo espacios se
  normalizaban igual, y ninguno de esos estados expresa la intención.
- **Alternativas comparadas:**
  - **A:** revocación total al reconciliar. Un error de configuración
    destruye todas las invitaciones pendientes, y al restablecer la lista
    hay que reenviarlas.
  - **B:** configuración inválida que bloquea sin revocar. Exige un
    mecanismo explícito para el retiro total.
- **Recomendación:** B con el valor único `ninguno`, más los cambios
  necesarios en P-67, P-70, los deltas, las tareas y el procedimiento de
  Render.
- **Sin hacer:** sin pruebas ni validación, sin stage, commit, push ni
  archivo.
