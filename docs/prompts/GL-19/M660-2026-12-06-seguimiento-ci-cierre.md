# M660. Seguimiento del CI del cierre de GL-19

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-19` |
| Tipo | seguimiento documental posterior al archivo |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `ffe8306a8e98c101da83865158e6289d80e977f9aa1aad6463786f320636c630` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M660 | 2026-12-06 17:36:03 |

**Numeración:** M660, por posición en la transcripción, con el mismo
procedimiento que M632 a M651. Según la convención vigente, los pedidos
intermedios no tienen registro individual: M652 (stage del cierre), M653
(commit del cierre), M654 (push y primera consulta del CI), M655 (lectura
del CI, intento 1), M656 (lectura de los registros de `test`), M657
(reintento del job fallido), M658 (consulta del intento 2, en curso) y
M659 (lectura del intento 2). M632 a M651 no cambian.

## Texto original

````text
Autorizo registrar el seguimiento posterior al archivo de GL-19, desde el stage del cierre hasta esta consulta. Determiná los números de mensaje por posición en la transcripción; no los supongas.

Dejá constancia de que:
- 46e0ff4 pasó el CI 47676809546 al primer intento.
- El commit de cierre 88aecf7 fue publicado y el run 47679090270 terminó en success en el intento 2. En el intento 1 falló solo test por el error intermitente de Selenium en spec/system/people_administration_spec.rb[1:4], de T1.3; el intento 2 reintentó solo test y pasó.
- No se conoce la cantidad de ejemplos del intento 2.
- La prueba no se modificó y el hallazgo corresponde a T1.3, fuera de GL-19.

Actualizá el diseño archivado, el plan, el ticket y los registros e índices de prompts según la convención, sin alterar otros registros históricos. No modifiques código ni la prueba intermitente.

Verificá git diff --check, openspec validate --all --strict y directamente los archivos nuevos o sin seguimiento. No corras pruebas ni hagas stage, commit, push o archivo. Mostrame los cambios y el estado de Git.
````

## Resultado registrado

- **Código:** `46e0ff4` pasó el CI [47676809546](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47676809546) al primer intento.
- **Commit del cierre (M653):** `88aecf7e9af778aaed84ae0084b5bf826ef0a82c`
  («docs(gl-19): archivar compartir y revocar entradas»), con el archivo
  del cambio, las specs principales, los estados vigentes y los registros
  M649 a M651.
- **Publicación (M654):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, desde `46e0ff4`, sin
  force, con la cuenta `pablo-wpify`; después se restauró
  `ppeuscovich-collab`.
- **CI [47679090270](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47679090270), intento 1 (M655 y M656):** `failure`, solo en `test`.
  `scan_ruby`, `scan_js` y `lint` pasaron. Falló una prueba de sistema de
  T1.3, `spec/system/people_administration_spec.rb[1:4]` («a 375 px crea
  una persona, le asigna un líder y termina la asignación»), con el error
  intermitente de Selenium «Node with given id does not belong to the
  document» (699 ejemplos, 1 fallo).
- **Intento 2 (M657 a M659):** con la autorización de Pablo, se reintentó
  solo el job fallido (`gh run rerun 47679090270 --failed`), una vez, y
  `test` pasó; el run terminó en `success`. No se consultaron los
  registros de `test` del intento 2, así que no se conoce su cantidad de
  ejemplos.
- **Prueba intermitente:** no se modificó; corresponde a T1.3, fuera de
  GL-19.
- **Documentos actualizados:** este registro, el README de GL-19, la fila
  de GL-19 en `prompts.md`, la sección «Seguimiento posterior al archivo»
  del diseño archivado, el estado del ticket y la fila 8 y el punto 11 del
  plan.
- **Validación:** `git diff --check` y `openspec validate --all --strict`.
- **Sin hacer:** cambios de código o de la prueba de T1.3, CI, stage,
  commit ni push.
