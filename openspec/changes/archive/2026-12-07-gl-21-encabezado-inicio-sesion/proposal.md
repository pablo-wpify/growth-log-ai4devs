# Proposal

> **Publicado, con el CI remoto en verde, y archivado (07/12/2026).**
> Commit `0b6f1c5`; el CI [47832866858](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47832866858) sobre `9b3515b`, que lo
> incluye, terminó en `success` (4.1); archivado en M710 (4.2).
> Decisiones de Pablo del 07/12/2026. Fuente:
> `docs/tickets/GL-21-encabezado-inicio-sesion.md`.

## Why

La página de inicio de sesión no dice a qué aplicación se entra ni para
qué sirve, y su aviso de error es más ancho que el formulario. Antes del
deploy del 09/12, Pablo pidió una presentación intencional y completa,
dentro de P-40 y sin funcionalidad nueva.

## What Changes

- Encabezado del login: el nombre «Growth Log» como texto, el texto
  «Feedback privado para líderes.» y el título «Iniciar sesión», antes de
  los avisos y del formulario.
- Un bloque de 24 rem que alinea el encabezado, los avisos y el
  formulario, con más aire arriba en pantallas anchas.
- Sin cambios en la autenticación, los mensajes, los campos ni otras
  pantallas.

## Capabilities

### Modified Capabilities

- `sign-in-presentation`: requisito nuevo «Encabezado del inicio de
  sesión» y «Bloque alineado del inicio de sesión»; el escenario de 375 px
  de «Adaptación a pantallas angostas» incluye el encabezado.

## Impact

- `app/views/sessions/new.html.erb` y `app/assets/stylesheets/application.css`.
- Pruebas de peticiones y de sistema de la presentación del login.
