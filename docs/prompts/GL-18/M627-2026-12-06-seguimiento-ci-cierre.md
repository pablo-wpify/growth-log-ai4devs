# M627. Seguimiento del CI del cierre de GL-18

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-18` |
| Tipo | seguimiento documental posterior al archivo |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `06ba12634c6af4eff966da4a6fabf72e39b4b5a4fb3261e742b83136d9283125` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M627 | 2026-12-06 15:24:45 |

**Numeración:** M627, por posición en la transcripción, con el mismo
procedimiento que M603 a M620. Según la convención vigente, los pedidos
intermedios no tienen registro individual: M621 (registro de M620 y
stage del cierre), M622 (commit del cierre), M623 (push), M624 (lectura
del CI, intento 1), M625 (reintento del job fallido) y M626 (lectura del
intento 2). M619 y M620 no cambian.

## Texto original

````text
Registrá el resultado final del CI del cierre de GL-18 en un seguimiento documental posterior al archivo. Usá el siguiente número correcto según el método posicional vigente; no lo supongas.

Dejá claro que el run 47663926737 falló en el intento 1 solo en test, por la falla intermitente de Selenium en una prueba de sistema de T1.3; y que en el intento 2 se reintentó solo el job fallido y pasó. scan_ruby, scan_js y lint habían pasado en el intento 1. No digas que la prueba se arregló ni inventes un conteo de ejemplos para el intento 2. Conservá los registros M619 y M620 como están y mencioná que los pedidos intermedios siguen sin registro individual según la convención vigente.

Actualizá el registro de seguimiento y los resúmenes vigentes de GL-18 que correspondan. No cambies código ni la prueba de T1.3; no ejecutes ni reintentes CI, y no hagas commit ni push. Mostrame el diff, git status --short, git diff --check y openspec validate --all --strict.
````

## Resultado registrado

- **Commit del cierre (M622):** `2434dccc7266573f249c6af30d1934f13c08e834`
  («docs(gl-18): registrar cierre y archivar baja de personas»), con el
  archivo del cambio, la spec principal, los estados vigentes y los
  registros M619 y M620.
- **Publicación (M623):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, desde `935b5e9`, sin
  force, con la cuenta `pablo-wpify`; después se restauró
  `ppeuscovich-collab`.
- **CI [47663926737](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47663926737), intento 1 (M624):** `failure`, solo en `test`.
  `scan_ruby`, `scan_js` y `lint` pasaron. Falló una prueba de sistema de
  T1.3, `spec/system/people_administration_spec.rb[1:4]` («a 375 px crea
  una persona, le asigna un líder y termina la asignación»), con el error
  intermitente de Selenium «Node with given id does not belong to the
  document». Es la misma falla intermitente vista una vez en local durante
  la implementación (M608), en una prueba que GL-18 no modificó.
- **Intento 2 (M625 y M626):** con la autorización de Pablo, se reintentó
  solo el job fallido (`gh run rerun 47663926737 --failed`), una vez, y
  `test` pasó; el run terminó en `success`. No se consultaron los
  registros de `test` del intento 2, así que no se informa su cantidad de
  ejemplos. La prueba de T1.3 no se modificó: sigue siendo intermitente.
- **Documentos actualizados:** este registro, el README de GL-18, la fila
  de GL-18 en `prompts.md`, la sección «Seguimiento posterior al archivo»
  del diseño archivado, el estado del ticket y la fila 7 y el punto 10 del
  plan.
- **Validación:** `git diff --check` y `openspec validate --all --strict`.
- **Sin hacer:** cambios de código o de la prueba de T1.3, CI, stage,
  commit ni push.
