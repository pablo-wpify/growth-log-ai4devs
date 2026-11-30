# M472. websocket-extensions 0.2.0

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | mantenimiento: decisión sobre la dependencia |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | escrito directamente en Claude Code, sin texto pegado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `d4735e3a265e16eee03f59718b9b5d03019c07d8b6c51f90da3a666eec13ab35` |
| Fecha y hora (UTC) | 2026-11-30 10:47:22 |

## Texto original

````text
2
````

## Resultado registrado

- **Decisión de Pablo:** la opción 2, `websocket-extensions` fijada en
  0.2.0, el mínimo que exige `websocket-driver` 0.9.1.
- **Cambio:** solo en `Gemfile.lock`, con 5 líneas agregadas y 5
  quitadas; `Gemfile` sin cambios.
  - El checksum de 0.2.0 se calculó desde la gema descargada y coincide
    con el que publica rubygems.org.
  - `bundle lock` no cambió nada más y `bundle install` instaló las dos
    versiones en local.
- **Detenido:** el diff se mostró antes de seguir.
- Se registró después, con M462 a M476.
