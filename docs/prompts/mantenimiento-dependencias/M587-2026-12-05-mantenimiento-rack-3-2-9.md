# M587. Registrar el mantenimiento de seguridad de Rack

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | Mantenimiento de seguridad de dependencias |
| Tipo | registro documental de un mantenimiento publicado |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `706b9a9a7fcd5c1c55d2937dcb4258ff0c38eb454db72e26373e2463b5fbed75` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M587 | 2026-12-05 17:50:17 |

**Numeración:** M587, por posición en la transcripción, con el mismo
procedimiento que M540 a M572 (las notificaciones automáticas de tareas no
se numeran). Los pedidos del mantenimiento no tienen registro propio:
M582, lectura de solo lectura del CI que falló; M583, preparación local
de la actualización y validaciones; M584, reenvío idéntico de M583, que
no se repitió; M585, commit local; y M586, push y lectura del CI. M577 a
M581 pertenecen a otros temas (inventario, y stage, commit y push del
registro de M427 de la revisión de UI) y tampoco tienen registro propio.

## Texto original

````text
Registrá el mantenimiento de seguridad de Rack ya publicado, para revisión. No hagas stage, commit ni push.

Determiná el próximo número M por posición en la transcripción, con el criterio vigente. No lo infieras del último número registrado. Si no podés verificarlo, detenete y reportá qué falta.

Hechos:
- M427 publicó documentación de la revisión de UI en `0b4f40d`; su CI `47545734639` falló en `scan_ruby` porque Rack era 3.2.8.
- El mantenimiento actualizó únicamente `Gemfile.lock` a Rack 3.2.9 en `f49a166`.
- `bin/bundler-audit update` pasó; `bin/ci` pasó localmente con 642 ejemplos y 0 fallos.
- El commit se publicó por fast-forward en `growth-log-publico/feature/entrega-final-pp`.
- El CI remoto `47549586129` terminó en success al primer intento, con `scan_ruby`, `scan_js`, `lint` y `test` en success. No indiques cantidad de ejemplos del CI remoto: sus logs de test no se consultaron.
- La cuenta usada fue `pablo-wpify` y después se restauró `ppeuscovich-collab`.

Clasificalo como mantenimiento de seguridad de dependencias, separado de GL-17/M427. Sigue la estructura documental existente; no reescribas el registro histórico de M427 ni toques cambios ajenos. Mostrá qué archivos proponés cambiar y el diff. Ejecutá `git diff --check` y `openspec validate --all --strict`; no corras pruebas ni CI.
````

## Resultado registrado

- **Origen:** el commit `0b4f40d8d6f3a85320a00be4da9bdc2731864211`, que
  registró M427 de la revisión de UI, disparó el CI [47545734639](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47545734639). Falló solo
  en `scan_ruby`, en el paso de `bin/bundler-audit`, por tres avisos de
  `rack` 3.2.8: CVE-2026-142590 / GHSA-frgv-948x-h96g (media),
  CVE-2026-142594 / GHSA-r243-pfwh-7rpx (baja) y GHSA-58mf-c3jj-277p
  (alta). `test`, `lint` y `scan_js` pasaron. El contenido de `0b4f40d`
  era solo documentación; los avisos son ajenos a ese commit y a GL-17.
- **Actualización (M583):** `bundle update rack --conservative`, sin
  restricciones sobre `rack` en el `Gemfile`. Cambió solo `Gemfile.lock`:
  `rack` de 3.2.8 a 3.2.9 y su checksum.
- **Verificación local:** `bin/bundler-audit update` en código 0 y
  `bin/ci` en código 0, con 642 ejemplos y 0 fallos. Una primera corrida
  de `bin/ci` terminó en código 1 porque PostgreSQL local no estaba en
  marcha; se inició con el comando de `CLAUDE.md` y la segunda corrida
  pasó.
- **Commit (M585):** `f49a16652b28767e5cbbdb16544e5f68680bd3ef`,
  «fix(deps): actualizar rack a 3.2.9», solo con `Gemfile.lock`.
- **Publicación (M586):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, desde `0b4f40d`, sin
  force, con la cuenta `pablo-wpify`; después se restauró
  `ppeuscovich-collab`.
- **CI remoto:** [47549586129](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47549586129), workflow «CI», evento push, en `success` al
  primer intento, con `scan_ruby`, `scan_js`, `lint` y `test` en
  `success`. No se consultaron los registros de `test`; no se informa la
  cantidad de ejemplos del CI remoto.
- **Clasificación:** mantenimiento de seguridad de dependencias, separado
  de GL-17 y de M427; sin ticket ni cambio de OpenSpec.
- **Validación de este registro:** `git diff --check` y
  `openspec validate --all --strict`.
- **Sin hacer:** pruebas, CI, stage, commit ni push.
