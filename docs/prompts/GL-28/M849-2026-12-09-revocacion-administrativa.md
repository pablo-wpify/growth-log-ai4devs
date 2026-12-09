# M849. Revocación administrativa (GL-28, I8: T8.1)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-28` |
| Tipo | fase documental e implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `1210c0090c8e57c6293657d6b288b4f4abc38c53164c8332f1f2848d68d239ea` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M849 | 2026-12-09 11:48:43 |

**Numeración:** M849, por posición en la transcripción, el siguiente
después de M848. Se registra en el mismo paso porque el pedido lo indica.

## Texto original

````text
Implementemos I8 / T8.1 como GL-28, siguiendo el análisis adjunto y las decisiones que Pablo aprobó.

Base informada: /home/pablo/code/ai4devs-entrega-1-pp, rama feature/entrega-final-pp, HEAD 65d59e5. Confirma la raíz con pwd y git rev-parse --show-toplevel. Lee las instrucciones del repo y revisa status y diffs; conserva todo lo existente y detente si aparece algo inesperado. Verifica que GL-28 siga libre. No toques .claude/.

Alcance: administración puede consultar las comparticiones vigentes y revocar una con motivo obligatorio, sin leer la entrada.
- Usa una sección «Comparticiones» en Administración.
- Muestra los metadatos mínimos del Anexo C: autor, destinatario, persona y fecha de la compartición. Usa nombres; no muestres correos ni contenido. La decisión de no mostrar correos debe fundarse en minimización de datos, no en P-91, que solo se refiere a la ficha.
- Define «vigente» con el comportamiento existente de las comparticiones y la asignación del destinatario: incluye las de personas inactivas con asignación aún activa; excluye las de asignaciones terminadas.
- El administrador puede revocar una compartición concreta, con motivo obligatorio. Guarda quién, cuándo y por qué en la compartición, sin sobrescribir una revocación anterior. No muestres el motivo al autor ni al destinatario ni lo incluyas en la lista. Añádelo al filtro de logs.
- No muestres historial de revocadas ni envíes notificaciones. Usa patrones existentes para confirmación, paginación y formularios; no inventes límites arbitrarios para el motivo.
- La administración no debe consultar feedback_entries ni mostrar contenido, fecha del hecho, señal, dimensión, impacto o evidencia.
- Protege consulta y revocación para administradoras activas; los demás roles reciben el resultado de autorización del patrón actual. No amplíes la autorización de revocar que tiene el autor.
- Prueba PT-10 y PT-1 de punta a punta, incluido el feed. Para la contradicción con P-58, interpreta la asignación como hecha por otra administradora.
- No cambies la revocación del autor sin motivo de GL-19.

Antes de editar, revisa de nuevo que las decisiones anteriores cubran estos límites. Si encuentras una ambigüedad material no resuelta —por ejemplo, un límite de motivo sin precedente aplicable— junta todas las preguntas necesarias en una sola consulta y espera respuesta antes de editar.

Sigue el flujo SDD: ticket y cambio OpenSpec, implementación, pruebas, y actualizaciones mínimas del plan. Registra este pedido con número, hora, texto fuente y hash verificados contra la transcripción. Mantén aparte los registros pendientes de GL-27; no los mezcles con GL-28.

Ejecuta las pruebas afectadas, bin/ci y openspec validate --all --strict. Como incluye interfaz, guarda una captura real con datos ficticios en ~/Descargas para revisión. No la copies al repo ni marques conformidad visual antes de que Pablo la revise.

No hagas stage, commit, push ni deploy. No toques Render. Al final informa decisiones, archivos, verificaciones y pendientes.
````

## Resultado registrado

- **Verificación previa:** HEAD `65d59e5`, con solo los registros
  pendientes de GL-27 sin commit, que no se tocaron; GL-28 libre.
- **Ambigüedades:** ninguna material; el motivo sigue el precedente del
  texto libre del repositorio (obligatorio, sin espacios solos y sin
  límite de largo), así que no hubo consulta.
- **Decisiones:** P-102 a P-109, aprobadas por Pablo en este pedido.
- **Documentos:** ticket
  [GL-28](../../tickets/GL-28-revocacion-administrativa.md), cambio
  `gl-28-revocacion-administrativa` con deltas de `entry-sharing`,
  `authorization` y `people-administration`, y el plan.
- **Implementación:** migración del motivo, modelo, rutas, controlador,
  vista, navegación interna, filtro de logs y estilos.
- **Verificación:** 22 pruebas fallaron primero por la razón esperada;
  `bin/ci` en código 0 con 818 ejemplos y 0 fallos; la prueba de sistema
  nueva, 5 de 5; `openspec validate --all --strict`, 27 de 27.
- **Capturas:** reales, con datos ficticios, en `~/Descargas`
  (`gl-28-comparticiones-1280.png`, `-375.png` y `-375-error.png`);
  conformidad visual pendiente.
- **Sin hacer:** stage, commit, push, deploy ni cambios en Render.
