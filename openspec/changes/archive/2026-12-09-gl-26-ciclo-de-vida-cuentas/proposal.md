# Proposal

> **Publicado y archivado, no desplegado (09/12/2026).** Pedido
> por Pablo; P-98 a P-101 decididas por Pablo; conformidad visual a 1280 px
> (M829), sin revisión en móvil. Publicado en `71f9876`, con el CI remoto
> en verde según Pablo (4.1); no desplegado en producción por decisión de
> Pablo (4.2) y archivado (4.3, M834). Fuente:
> `docs/tickets/GL-26-ciclo-de-vida-cuentas.md`.

## Why

I7 del Anexo G pide desactivar cuentas, invalidar sus sesiones y que
siempre quede una administradora activa (T7.2, T7.3), además de probar la
cuenta con las dos funciones (T7.4). Hoy no existe ninguna acción para
desactivar ni para cambiar el rol, y el Anexo G marcaba como bloqueante
cómo se quita el rol; Pablo lo resolvió (P-98).

## What Changes

- En el listado de cuentas, para cada cuenta activa ajena: «Desactivar
  cuenta» y el cambio de rol entre «Líder» y «Administradora», con
  confirmación (P-98, P-100, P-101).
- Desactivar fija la fecha, elimina las sesiones de la cuenta y no toca
  entradas ni asignaciones (AM-2). Sin reactivación (P-99).
- Desactivar o quitar el rol se rechaza para la última administradora
  activa, con un bloqueo consultivo de PostgreSQL que serializa los
  cambios, como la creación del primer administrador (AM-4).
- Pruebas de PT-5, PT-6, PT-9 (también concurrente) y 1.21.

## Capabilities

### New Capabilities

- `account-lifecycle`: acciones del listado, desactivación, entradas de
  una cuenta desactivada, cambio de rol, última administradora y cuenta
  con las dos funciones.

## Impact

- `config/routes.rb`, `app/controllers/administration/accounts_controller.rb`,
  `app/services/account_administration.rb`,
  `app/views/administration/accounts/index.html.erb` y la hoja de estilos.
- Pruebas de peticiones, de servicio (concurrencia), de sistema y de
  cobertura de autorización.
