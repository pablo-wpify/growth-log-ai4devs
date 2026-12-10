# Design

> **Pedido por Pablo (M913) e implementado en local el 10/12/2026;
> publicado en `c63903d` (M914), con el CI en verde (M916), y archivado
> (M918). Sin deploy.** Fuente:
> `docs/tickets/GL-31-addressable-2-10-0.md`.

## Context

- **Lockfile antes del cambio** (`Gemfile.lock` en `ac17049`):
  `addressable (2.9.2)`, con `public_suffix (>= 2.0.2, < 8.0)`. La pide
  solo `capybara`, sin restricción de versión, y `capybara` está en el
  grupo `:test` del `Gemfile`. Checksum `9117c7e7…`, igual al de la
  variante `ruby` de 2.9.2 en RubyGems.
- **Uso en la aplicación:** ningún archivo de `app/`, `config/`, `lib/`
  ni `spec/` usa `Addressable` directamente. La gema solo la usa
  Capybara en las pruebas de sistema.
- **Versiones disponibles** (API de RubyGems, 10/12/2026): 2.10.0
  (23/11/2026) es la única posterior a 2.9.2. No hay una 2.9.x
  corregida, así que la actualización es de versión menor. 2.10.0 pide
  Ruby `>= 2.2` y el mismo `public_suffix (>= 2.0.2, < 8.0)`.

## Avisos (`bin/bundler-audit`, base actualizada el 10/12/2026)

Todos afectan a `addressable` 2.9.2 y se corrigen en `>= 2.10.0`.

| Aviso | Severidad | Tema |
|---|---|---|
| CVE-2026-141524 / GHSA-q5vw-6v74-fg2g | baja | `Template#match` y `#extract` toman nombres de variables de la URI |
| CVE-2026-141525 / GHSA-jrfq-gw62-2f3j | media | ReDoS en plantillas (MRI Ruby 3.2 y TruffleRuby) |
| CVE-2026-141526 / GHSA-xfg6-27c4-wr4r | media | ReDoS en plantillas con variables expandidas |
| CVE-2026-141527 / GHSA-grhv-8jgq-r74x | media | ReDoS en plantillas con texto literal entre expresiones |
| CVE-2026-141528 / GHSA-xj9m-f88p-5j38 | media | ReDoS en plantillas con varias variables |
| CVE-2026-141529 / GHSA-h78h-gj97-g737 | baja | construcción cuadrática de la expresión regular de plantillas |
| CVE-2026-141530 / GHSA-fccw-gx6q-mh6c | baja | IDNA sin la regla bidi de nameprep |
| CVE-2026-141531 / GHSA-x378-rg7m-2c49 | baja | `display_uri` con un límite de etiqueta engañoso (U+3002) |
| CVE-2026-141532 / GHSA-cwmp-x65r-27fv | baja | `URI#origin=` toma el host de userinfo |
| CVE-2026-141535 / GHSA-c7j3-jq7p-v3pr | baja | `URI#hostname` quita corchetes de hosts que no son IP |
| CVE-2026-141536 / GHSA-qg8x-qm93-fw27 | baja | `URI#request_uri` sin codificar caracteres de control |
| CVE-2026-141537 / GHSA-v6hg-69pc-4f3f | baja | normalización cuadrática con marcas combinantes |
| CVE-2026-141538 / GHSA-qrq6-rcpx-pmm6 | media | setters de userinfo guardan delimitadores sin codificar |
| CVE-2026-141539 / GHSA-mrrj-5mhw-rcf2 | media | IDNA nativo trunca el host en un NUL codificado |

**Aplicabilidad:** baja. La gema no se carga en la aplicación desplegada
(grupo `:test`) y solo procesa URLs de las pruebas de sistema, generadas
por el propio proyecto. Se actualiza igual, porque la auditoría la marca
por versión y bloquea `bin/ci`. Los avisos se tomaron de la base de
`bundler-audit`; no se contrastaron uno por uno con otras fuentes.

## Decisions

### 1. `addressable` 2.10.0 con `--conservative`

- Es la versión mínima que resuelve los 14 avisos y la única disponible
  después de 2.9.2.
- `--conservative` evita actualizar dependencias compartidas. No se usó
  `--patch` porque no existe una versión de parche corregida.
- Resultado: solo cambiaron la versión y el checksum de `addressable` en
  `Gemfile.lock`.

### 2. Sin deploy

- La gema no forma parte del bundle de producción, así que el cambio no
  requiere deploy para corregir la exposición.

## Verificación local (10/12/2026)

- Antes: `bin/bundler-audit` en código 1, con los 14 avisos.
- Checksum de 2.10.0 en el lockfile igual al de la API de RubyGems
  (`5e13b9c0…`).
- `bundle exec` carga 2.10.0.
- `bin/bundler-audit update` en código 0 y `bin/bundler-audit`: «No
  vulnerabilities found».
- `bin/ci` en código 0, con 827 ejemplos y 0 fallos.
- `openspec validate --all --strict`: ver tareas.

## Publicación y archivo

- Commit `c63903d` publicado en `feature/entrega-final-pp` (M914); CI
  [48441144115](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48441144115) en `success`, con los cuatro jobs en verde y
  827 ejemplos y 0 fallos (M916).
- Archivado en M918, sin deltas de specs. Sin deploy: la gema está solo en
  el grupo `:test`.
