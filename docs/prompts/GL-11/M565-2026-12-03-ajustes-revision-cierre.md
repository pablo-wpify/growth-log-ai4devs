# M565. Ajustes de revisión al cierre archivado de GL-11

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-11` |
| Tipo | corrección documental tras la revisión |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `1a1b1b583baa4570e98d87121a78a94e4c93220e90a8f987022bdf30d368e4e6` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M565 | 2026-12-03 13:40:42 |

**Numeración:** M565, por posición en la transcripción, con el mismo
procedimiento que M540 a M561; el pedido anticipaba «probablemente M562».
M562 preparó, en solo lectura, el material de revisión del cierre
(`~/Descargas/gl-11-archivo-revision.diff`, fuera del repositorio); M563
fue su reenvío idéntico, que no se rehízo, y M564, una pregunta sobre ese
archivo. No tienen registro propio.

## Texto original

````text
Aplicá los dos ajustes de revisión al cierre archivado de GL-11. No stages ni hagas commit.

Antes de editar, verificá que la rama sea feature/entrega-final-pp, HEAD siga en 4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3 y el stage esté vacío. Revisá el estado y el diff actuales. Si alguna condición no coincide, detenete y reportalo.

1. En docs/tickets/GL-11-presentacion-inicio-sesion.md, aclarale al lector que la viñeta que dice que la tarea 3.3 no tenía evidencia y que el archivo seguía pendiente describe el estado histórico de M243, anterior al cierre de M558 y M561. Conservá esa historia; no dejes que parezca el estado actual.
2. Conservá sin cambios las entradas M403 y M428 de prompts.md: son trabajo previo ajeno a GL-11 y no deben perderse. No las incluyas accidentalmente en el futuro commit de GL-11. Informá qué hunk de prompts.md contiene esas entradas y cómo separarlo al preparar el stage, pero no ejecutes git add ni modifiques ese hunk.
3. Conservá las actualizaciones de GL-04 en docs/plan-entrega-final.md que pertenecen a M540.

Registrá este pedido con el próximo identificador disponible (probablemente M562), en docs/prompts/GL-11/, y actualizá su README y prompts.md en la sección correcta. No alteres otros registros ni estados.

Ejecutá git diff --check y openspec validate --all --strict. No corras pruebas ni CI. No hagas stage, commit, push, archive, reset, checkout ni stash. Al terminar, informá los archivos cambiados, las validaciones y el hunk que deberá excluirse del commit de GL-11.
````

## Resultado registrado

- **Estado inicial:** rama `feature/entrega-final-pp`, HEAD
  `4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3`, stage vacío y el mismo
  estado de trabajo que dejó M561.
- **Ticket:** la viñeta «No se archivó en M243» quedó marcada como estado
  histórico, ya superado, con remisión al cierre de M558 y M561. El resto
  de la historia no cambió.
- **`prompts.md`:** las entradas M403 y M428 de «Mensajes sin registro» no
  se tocaron; son trabajo previo ajeno a GL-11 y quedan fuera de su
  commit.
- **Plan:** las actualizaciones de GL-04 escritas en M540 no se tocaron.
- **Validación:** `git diff --check` y `openspec validate --all --strict`.
- **Sin hacer:** pruebas, CI, stage, commit ni push.
