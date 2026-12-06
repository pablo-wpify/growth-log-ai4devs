# M681. Publicación de GL-20

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `mantenimiento-pruebas` |
| Tipo | seguimiento de la publicación |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `938ce5df8a088b74b71769aa636ccd9249bcafef8617148ee912ff01b5321c4d` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M681 | 2026-12-06 23:23:34 |

**Numeración:** M681, por posición en la transcripción, con el mismo
procedimiento que M672 y M675. Según la convención vigente, los pedidos
intermedios no tienen registro individual: M676 (stage), M677 (commit),
M678 (push y primera consulta del CI), M679 (consulta del CI, en curso) y
M680 (el mismo texto que M679, que leyó el resultado). M672 y M675 no
cambian.

## Texto original

````text
Autorizo actualizar el ticket GL-20 y registrar el seguimiento de publicación:
commit 5b7f40e4cb577f94aa77544886e1faa6796c510a publicado en
growth-log-publico/feature/entrega-final-pp; CI 47715080380 en success al
primer intento, con los cuatro jobs en verde. No indiques una cantidad de
ejemplos remotos. Aclará que esta es la primera corrida remota con el ajuste
y que la evidencia de estabilidad sigue siendo la local: 180/180 a 375 px.

Determiná por posición en la transcripción el número de este pedido, sin
suponerlo. Registralo en docs/prompts/mantenimiento-pruebas/ y actualizá su
README y prompts.md según la convención.

No cambies el spec ni otros archivos. No corras pruebas ni hagas stage,
commit o push. Verificá git diff --check y revisá directamente los archivos
nuevos o sin seguimiento. Mostrame los cambios y el estado de Git.
````

## Resultado registrado

- **Commit (M677):** `5b7f40e4cb577f94aa77544886e1faa6796c510a`
  («test(gl-20): estabilizar prueba de sistema de T1.3»), sobre `49b14ba`.
- **Publicación (M678):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, sin force, con la cuenta
  `pablo-wpify`; después se restauró `ppeuscovich-collab`.
- **CI [47715080380](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47715080380) (M679 y M680):** `success` al primer intento, con
  `scan_ruby`, `scan_js`, `lint` y `test` en verde. Sin cantidad de
  ejemplos remotos: no se consultaron los registros de `test`.
- **Alcance:** primera corrida remota con el ajuste; la evidencia de
  estabilidad sigue siendo la local, 180 de 180 corridas de `[1:4]` a
  375 px.
- **Documentos actualizados:** el ticket GL-20 (estado y sección
  «Publicación»), este registro, el README de la etapa y su fila en
  `prompts.md`.
- **Sin hacer:** cambios en el spec, pruebas, stage, commit ni push.
