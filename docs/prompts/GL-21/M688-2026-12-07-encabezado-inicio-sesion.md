# M688. Encabezado y jerarquía del inicio de sesión (GL-21)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-21` |
| Tipo | fase documental e implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `8363665b1de31cace55a8d3973579a9d8bae84f6e7b88b4511b225d9a8942218` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M688 | 2026-12-07 03:04:37 |

**Numeración:** M688, por posición en la transcripción, con el mismo
procedimiento que las etapas anteriores (las notificaciones automáticas de
tareas y las respuestas a preguntas de opción no se numeran).

## Texto original

````text
Antes del deploy del 09/12, revisá y mejorá de forma acotada la pantalla actual de login de Growth Log. Quiero que se sienta intencional y completa, manteniendo el lenguaje visual existente y sin agregar funcionalidad.

Limitá el cambio a la presentación del login: jerarquía, espaciado, contenido introductorio breve y adaptación móvil. No cambies autenticación, permisos ni otras pantallas. No agregues acceso con Google ni texto que prometa registro o invitaciones disponibles si no lo están en producción.

Prepará capturas a 1280 × 900 y 375 × 812 para revisión. Comprobá estados de error y foco de teclado con el flujo existente. Mostrame la propuesta, el diff y git status. No hagas stage, commit, push ni deploy.
````

## Resultado registrado

- **Conflicto detectado antes de cambiar nada:** P-40 limita el login a
  heredar el borde de los campos, el foco y el botón común, sin tarjeta,
  marca, fondo ni tipografía nuevos. Se preguntó el alcance.
- **Respuestas de Pablo a las preguntas de alcance** (en la misma
  conversación; no son mensajes numerados): «Dentro de P-40
  (Recomendado)»; sobre el texto, «podria ser 1 + el nombre de la app?»
  (texto breve de privacidad más el nombre de la aplicación); sobre el
  proceso, «SDD y sigo (Recomendado)».
- **Documentos:** ID GL-21 (el siguiente libre), ticket, propuesta,
  diseño, tareas y delta de `sign-in-presentation` (dos requisitos
  `ADDED` y uno `MODIFIED`). `openspec validate --all --strict`: 25 de 25.
- **Pruebas primero:** cinco ejemplos nuevos; cuatro fallaron por la
  razón esperada y el de «sin promesas» ya pasaba.
- **Implementación:** bloque `div.sign-in` de 24 rem con el nombre, el
  título y el texto; centrado y aire arriba desde 40 rem.
- **Desvío:** «Registro privado de feedback para líderes.» hizo fallar la
  prueba vigente de `sessions_spec` que prohíbe «registr»; la prueba no se
  tocó y el texto pasó a «Feedback privado para líderes.».
- **Verificación:** `bin/ci` en código 0, con 704 ejemplos; capturas a
  1280 × 900 y 375 × 812 en una base descartable, ya eliminada.
- **Sin hacer:** stage, commit, push ni deploy.
