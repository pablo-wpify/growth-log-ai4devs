# M703. Registrar el mantenimiento de seguridad de `websocket-driver`

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | Mantenimiento de seguridad de dependencias |
| Tipo | registro documental de un mantenimiento verificado en local, sin publicar |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `bc91ae2fb9f1e2e5890499bf4120e43480b9ed4fb04b771dfa9ba3f299b5a4a0` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M703 | 2026-12-07 13:25:11 |

**Numeración:** M703, por posición en la transcripción, con el mismo
procedimiento que M587 (las notificaciones automáticas de tareas y las
respuestas a preguntas de opción no se numeran). Los pedidos del
mantenimiento no tienen registro propio: M700, lectura de solo lectura del
registro de `scan_ruby`; M701, actualización de `websocket-driver` en
`Gemfile.lock`; y M702, comparación del checksum, `bin/bundler-audit` y
`bin/ci`. M695 a M699 pertenecen a GL-21 (corrección del plan, stage,
commit, push y lectura del CI) y no se registran en esta etapa.

## Texto original

````text
Autorizo registrar el mantenimiento de websocket-driver en docs/prompts/mantenimiento-dependencias/, siguiendo las convenciones existentes.

Registrá los hechos comprobados: actualización de 0.9.1 a 0.9.2 solo en Gemfile.lock, checksum coincidente con RubyGems, bin/bundler-audit sin vulnerabilidades y bin/ci con 704 ejemplos y 0 fallos. Aclará que todavía no hay commit, push ni CI remoto, y que GL-21 4.1 sigue pendiente.

Determiná la numeración según el procedimiento de registros anteriores y verificá los hashes del texto registrado. Actualizá solo los archivos necesarios de ese índice y prompts.md; no inventes un ID GL ni un ticket si la convención de mantenimiento no lo requiere. No cambies código, pruebas, otros registros ni Gemfile.lock.

Verificá enlaces y espacios. Mostrame el diff y git status --short. No hagas stage, commit, push ni deploy.
````

## Resultado registrado

- **Origen:** el commit `0b6f1c59099433472b89b6884d5c2f5093988d54` de
  GL-21 disparó el CI [47826075894](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47826075894). Falló solo en `scan_ruby`, en el paso de
  `bin/bundler-audit`, por dos avisos de criticidad alta de
  `websocket-driver` 0.9.1: CVE-2026-144293 / GHSA-q3c8-h5pg-2836
  («Excessive memory use caused by draft-75/76 buffering») y
  CVE-2026-144294 / GHSA-xr87-hm5c-qpwp («Memory exhaustion when a client
  ignores the Close frame»), con la solución `>= 0.9.2`. `bin/brakeman`
  no informó advertencias, y `test`, `lint` y `scan_js` pasaron. GL-21 no
  cambió `Gemfile.lock`; la gema llega por `actioncable` 8.1.4.1
  (`websocket-driver (>= 0.6.1)`).
- **Actualización (M701):** `bundle update websocket-driver --conservative
  --patch`. Cambió solo `Gemfile.lock`: `websocket-driver` de 0.9.1 a
  0.9.2 y su checksum; sus dependencias y `websocket-extensions` 0.2.0 no
  cambiaron.
- **Checksum (M702):** el de 0.9.2 en el lockfile,
  `e209b7fc987347ece48aec8ef724f6281ae8d3c540bf018f2cfb84923339f576`,
  coincide con el que publica la API de RubyGems para la variante `ruby`,
  con el procedimiento de GL-12.
- **Verificación local (M702):** `bundle exec` carga 0.9.2;
  `bin/bundler-audit update` en código 0 y `bin/bundler-audit` sin
  vulnerabilidades; `bin/ci` en código 0, con 704 ejemplos y 0 fallos.
- **Clasificación:** mantenimiento de seguridad de dependencias, separado
  de GL-21; sin ticket ni cambio de OpenSpec, como el de Rack.
- **Publicación (actualizado en M709):** commit
  `9b3515b10af5af5b4cda00588bb596a64332c51d` («fix(deps): update
  websocket-driver to 0.9.2», M705), publicado con push fast-forward en
  `growth-log-publico/feature/entrega-final-pp` con la cuenta
  `pablo-wpify` (M706); CI [47832866858](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47832866858) en `success` al primer
  intento, con `scan_ruby`, `scan_js`, `lint` y `test` en verde (M707 y
  M708). No se informa la cantidad de ejemplos remotos. Con ese CI, la
  tarea 4.1 de GL-21 quedó registrada en M709.
- **Validación de este registro:** `git diff --check` y revisión de
  enlaces.
- **Sin hacer:** cambios de código, pruebas o `Gemfile.lock` en este
  pedido, stage, commit, push ni deploy.
