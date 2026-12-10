# GL-31. `addressable` 2.10.0 por los avisos de seguridad de diciembre de 2026

> Ticket de mantenimiento de seguridad de la entrega final, separado de
> otros cambios, como [GL-12](GL-12-avisos-msgpack-puma.md). GL-31 es el
> siguiente ID libre después de GL-30: no aparece en el repositorio, los
> cambios de OpenSpec, las ramas ni el historial (comprobado el
> 10/12/2026). Lugar en la secuencia: [plan de la entrega
> final](../plan-entrega-final.md). Cambio de OpenSpec:
> [`gl-31-addressable-2-10-0`](../../openspec/changes/gl-31-addressable-2-10-0/proposal.md).
> **Estado (10/12/2026): implementado y verificado en local; publicación
> autorizada por Pablo en un commit propio, con el CI remoto pendiente
> hasta consultarlo.** Pedido por Pablo, con la documentación SDD y la
> actualización en el mismo pedido. Sin deploy y sin archivar.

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
  [diseño del cambio](../../openspec/changes/gl-31-addressable-2-10-0/design.md).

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

## Pendiente

- CI remoto del commit que publica GL-31 (criterio 5 y tarea 3.1 del
  cambio); se registra al conocer su resultado.
- Archivo del cambio, después del CI remoto en verde y con autorización
  de Pablo.
- **Registro de prompts:** los dos pedidos de GL-31 (10/12/2026,
  00:28:46 y 00:34:35 UTC) no tienen registro propio. Su texto, hora y
  SHA-256 se pueden verificar en la transcripción, pero su número M no:
  entre M879 y estos pedidos hay entradas que las reglas registradas no
  resuelven (dos mensajes enviados mientras el asistente trabajaba, una
  imagen pegada y comandos `/chrome`), y M880 a M882 tampoco tienen
  registro. Falta una decisión de Pablo sobre esas entradas.
