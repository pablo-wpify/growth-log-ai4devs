# M471. Actualización de websocket-driver

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | mantenimiento: dependencia con aviso de seguridad |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `80f6d87dfcff70e064adbaf8e805ce83e5c9a329b917ddfdeef0fc1103d6108c` |
| Fecha y hora (UTC) | 2026-11-30 10:42:46 |

## Texto original

````text
Autorizo preparar localmente, como cambio separado, la actualización de `websocket-driver` en `Gemfile.lock` para corregir el hallazgo de `scan_ruby`. No autorizo commit ni push.

Antes de modificar, verificá que HEAD y upstream sigan en `98e271bebc3c515871af98af941ac92862bf7aa5`. Conservá intactos todos los cambios sin stage y sin seguimiento.

Actualizá la dependencia a `websocket-driver` 0.9.1, si Bundler puede resolverla con un cambio mínimo. No agregues la gema al `Gemfile` ni modifiques otros archivos. Si la resolución requiere cambios adicionales en `Gemfile.lock` o cualquier otro archivo, detenete y mostrame el diff antes de continuar.

Si el cambio queda limitado a `Gemfile.lock`, ejecutá `bin/bundler-audit update` y `bin/ci`. Después mostrame el diff completo, el resultado de ambos comandos y `git status`. No hagas `git add`, commit, push, amend ni archive.
````

## Resultado registrado

- **Verificación previa:** HEAD y upstream en `98e271b`; `Gemfile` y
  `Gemfile.lock` sin cambios.
- **Resolución:** `bundle lock --update websocket-driver --conservative`
  llevó `websocket-driver` a 0.9.1, que exige `websocket-extensions`
  0.2.0 o posterior; Bundler eligió 0.3.0.
- **Detenido:** el cambio adicional en `Gemfile.lock` se mostró antes de
  seguir, con tres opciones: aceptar 0.3.0, fijar 0.2.0 o descartar.
- **Sin hacer:** sin `bin/bundler-audit update` ni `bin/ci`, sin
  `git add` ni commit.
- Se registró después, con M462 a M476.
