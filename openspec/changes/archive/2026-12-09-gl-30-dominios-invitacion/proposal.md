# Proposal

> **Publicado y archivado, no desplegado (09/12/2026).** Publicado en
> `6ceefd7`, con el CI remoto en verde según Pablo (4.1); la variable de
> producción no está aplicada y el despliegue se difiere al despliegue
> final conjunto (4.2, M879); archivado (4.3, M879). Fuente:
> `docs/tickets/GL-30-dominios-invitacion.md`.

## Why

Pablo necesita invitar cuentas de `auntap.com` y de `gmail.com`. La lista
de dominios ya es configuración externa (`GROWTH_LOG_INVITATION_DOMAINS`)
y los dos dominios pasan la validación de formato, pero P-67 permitía solo
dominios corporativos y `gmail.com` es un proveedor público. P-114 ajusta
esa regla.

## What Changes

- P-114 ajusta P-67: se permite cualquier dominio nombrado explícitamente
  en la configuración, incluidos proveedores públicos como `gmail.com`,
  siempre por invitación de una administradora.
- El requisito «Dominios corporativos permitidos» pasa a llamarse
  «Dominios permitidos», con el mismo texto y un escenario nuevo para un
  proveedor público nombrado en la lista.
- Pruebas de modelo y de peticiones para `auntap.com` y `gmail.com`, y
  para el rechazo de `otro.test`, `mail.gmail.com` y `gmail.co`.
- Valor previsto para producción documentado en `docs/desarrollo.md`,
  pendiente de que Pablo lo aplique en Render.
- Sin cambios de código.

## Capabilities

### Modified Capabilities

- `account-invitations`: el requisito de dominios se renombra y suma un
  escenario.

## Impact

- `spec/models/invitation_domains_spec.rb` y
  `spec/requests/account_invitations_spec.rb`.
- `docs/desarrollo.md` y el plan de la entrega final.
