# GL-31. `addressable` 2.10.0 por los avisos de seguridad de diciembre de 2026

> Ticket de mantenimiento de seguridad de la entrega final, separado de
> otros cambios, como [GL-12](GL-12-avisos-msgpack-puma.md). GL-31 es el
> siguiente ID libre después de GL-30: no aparece en el repositorio, los
> cambios de OpenSpec, las ramas ni el historial (comprobado el
> 10/12/2026). Lugar en la secuencia: [plan de la entrega
> final](../plan-entrega-final.md). Cambio de OpenSpec:
> [`gl-31-addressable-2-10-0`](../../openspec/changes/archive/2026-12-09-gl-31-addressable-2-10-0/proposal.md),
> archivado (M918).
> **Estado (10/12/2026): cerrado y archivado.** Pedido por Pablo en M913,
> con la documentación SDD y la actualización en el mismo pedido.
> Publicado en `c63903d` (M914), con el CI [48441144115](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48441144115)
> en `success` (M916). Sin deploy: la gema está solo en el grupo `:test`.

## Problema

Los CI de `0e6667c`
([48436070402](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48436070402))
y `ac17049`
([48439244825](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48439244825)),
dos commits solo documentales, fallaron únicamente en `scan_ruby`, en el
paso de `bin/bundler-audit`. La base de avisos, actualizada el 10/12/2026,
informa 14 avisos contra `addressable` 2.9.2, todos con la solución
`>= 2.10.0`. El CI de `66247bc`
([48398270887](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48398270887))
había pasado antes de esa actualización, con el mismo `Gemfile.lock`.
Mientras los avisos sigan, `bin/ci` y el CI remoto fallan para cualquier
cambio.

## Objetivo

Volver a satisfacer la auditoría de gemas de `bin/ci` con una actualización
dirigida de `addressable` a la primera versión corregida, sin tocar el
`Gemfile`, otras gemas ni la funcionalidad del producto.

## Alcance

- `Gemfile.lock`: `addressable` de 2.9.2 a 2.10.0, con
  `bundle update addressable --conservative`, y su checksum.
- Evaluación de la exposición de la aplicación a los avisos, en el
  [diseño del cambio](../../openspec/changes/archive/2026-12-09-gl-31-addressable-2-10-0/design.md).

## Fuera de alcance

- Otras gemas, Ruby, Bundler, el `Gemfile`, código, pruebas y
  configuración.
- Deploy en Render: `addressable` está solo en el grupo `:test`, por
  Capybara, así que no forma parte de la aplicación desplegada.

## Criterios de aceptación

1. `Gemfile.lock` tiene `addressable (2.10.0)` con el checksum que publica
   RubyGems para la variante `ruby`, y ningún otro cambio.
2. `bin/bundler-audit update` y `bin/bundler-audit` terminan sin
   vulnerabilidades.
3. `bin/ci` termina con código 0.
4. `openspec validate --all --strict` pasa.
5. El CI remoto del commit que publique el cambio termina en verde en
   `scan_ruby`, `scan_js`, `lint` y `test`; hasta ejecutarlo, queda
   pendiente.

## Evidencia (10/12/2026, local)

- `bin/bundler-audit` antes del cambio: código 1, con los 14 avisos de
  `addressable` 2.9.2.
- `bundle update addressable --conservative`: solo cambiaron la versión y
  el checksum de `addressable`; `public_suffix` y el `Gemfile` siguen
  iguales.
- Checksum de 2.10.0 en el lockfile:
  `5e13b9c001adf01dd65ad6e0d2a91d2bc07885c0ff2b83f48cbcd95e08d9de62`,
  igual al de la API de RubyGems.
- `bundle exec` carga 2.10.0; `bin/bundler-audit`: «No vulnerabilities
  found».
- `bin/ci` en código 0: estilo, auditoría de gemas, auditoría de
  importmap y Brakeman en verde; 827 ejemplos y 0 fallos.

## Publicación y cierre

- **Commit (M914):** `c63903d4510886a4b9e07daa7320e5cffbe90ffb`
  («fix(gl-31): actualizar addressable por avisos de seguridad»),
  publicado con push fast-forward en `feature/entrega-final-pp` con la
  cuenta `pablo-wpify`.
- **CI (M914 a M916):** [48441144115](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48441144115) en `success` al primer
  intento: `scan_ruby`, `scan_js`, `lint` y `test` en success, con 827
  ejemplos y 0 fallos. Lo consultó el asistente: en M914 todavía no
  aparecía, en M915 estaba en curso y en M916 había terminado. Cumple el
  criterio 5.
- **Archivo (M918):** cambio archivado en
  [`openspec/changes/archive/2026-12-09-gl-31-addressable-2-10-0`](../../openspec/changes/archive/2026-12-09-gl-31-addressable-2-10-0/),
  sin deltas de specs.
- **Commit documental del cierre (M920):** `130c25e`, con el CI
  [48443093314](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48443093314) en `success` (M921): los cuatro
  jobs en verde, con 827 ejemplos y 0 fallos.
- **Commit del registro del CI (M923):** `9b2a72d`, con el CI
  [48444003144](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48444003144) en `success` (M927): los cuatro
  jobs en verde, con 827 ejemplos y 0 fallos.
- **Commit del registro del CI de `9b2a72d` (M929):** `541c3eb`, con el
  CI [48444962493](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48444962493) en `success` (M931): los
  cuatro jobs en verde, con 827 ejemplos y 0 fallos.
- **Registro de prompts:** [GL-31](../prompts/GL-31/README.md) (M913, M914,
  M918, M920, M922, M923, M928, M929 y M932; numeración corregida en M920
  con la opción A de M366).
