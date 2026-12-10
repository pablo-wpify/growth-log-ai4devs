# Proposal

> **Pedido por Pablo (M913) e implementado en local el 10/12/2026;
> publicado en `c63903d` (M914), con el CI en verde (M916), y archivado
> (M918). Sin deploy.**

## Why

El 10/12/2026, con la base de avisos actualizada, `bin/bundler-audit`
informa 14 avisos contra `addressable` 2.9.2, con la solución `>= 2.10.0`.
Por eso fallaron en `scan_ruby` los CI de `0e6667c` (48436070402) y
`ac17049` (48439244825), dos commits solo documentales, y `bin/ci` falla
para cualquier cambio. Fuente: `docs/tickets/GL-31-addressable-2-10-0.md`.

## What Changes

- `Gemfile.lock`: `addressable` de 2.9.2 a 2.10.0, con
  `bundle update addressable --conservative`, y su checksum.
- Ninguna dependencia cambia: `addressable` 2.10.0 pide el mismo
  `public_suffix (>= 2.0.2, < 8.0)`, y `capybara`, la única gema que la
  requiere, no fija su versión.
- Sin cambios en el `Gemfile`, Ruby, Bundler, otras gemas, código,
  pruebas ni configuración.

## Capabilities

### New Capabilities

Ninguna.

### Modified Capabilities

Ninguna. El requisito que este cambio vuelve a satisfacer ya existe:
«Verificación local en un solo comando» de `quality-pipeline`, que incluye
la auditoría de gemas vulnerables en `bin/ci`. Ninguna spec fija la
versión de `addressable`. El cambio declara `skip_specs: true`, como
GL-12.

## Impact

- `Gemfile.lock` y las gemas instaladas localmente.
- Desbloquea `bin/ci` y el CI remoto.
- Sin efecto en Render: `addressable` está solo en el grupo `:test`.
