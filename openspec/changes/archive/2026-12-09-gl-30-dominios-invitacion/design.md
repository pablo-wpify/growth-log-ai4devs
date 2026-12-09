# Design

> Publicado y archivado, no desplegado (09/12/2026). Publicado en
> `6ceefd7`, con el CI remoto en verde según Pablo (4.1); la variable de
> producción no está aplicada y el despliegue se difiere al despliegue
> final conjunto (4.2, M879); archivado (4.3, M879). Fuente:
> `docs/tickets/GL-30-dominios-invitacion.md`.

## Context

T1.2 de GL-04 dejó los dominios permitidos como configuración de cada
instalación, en `GROWTH_LOG_INVITATION_DOMAINS` (P-67, M434 y M436). En
producción, según Pablo, el valor es `wpify.app,lidr.co` (GL-22, M719 y
M771). P-67 decía «Solo dominios corporativos». Pablo pidió sumar
`auntap.com` y `gmail.com` (M875); el asistente señaló el conflicto con
P-67 antes de editar, y Pablo aprobó P-114 y este cambio (M876).

## Goals / Non-Goals

**Goals:** registrar P-114, renombrar el requisito sin cambiar su texto,
probar los dos dominios y el rechazo de los parecidos, y documentar el
valor previsto para producción.

**Non-Goals:** cambiar código o la validación de formato, reglas
especiales para proveedores públicos, cambiar la variable en Render y el
reporte para 1:1.

## Decisions

### D1. Sin cambios de código (P-114)

`InvitationDomains.configuration` ya acepta `auntap.com` y `gmail.com` y
compara el dominio completo, sin subdominios implícitos: `mail.gmail.com`
y `gmail.co` no coinciden con `gmail.com`. La lista sigue saliendo de la
variable. Las pruebas nuevas protegen ese comportamiento.

### D2. Renombre del requisito

«Dominios corporativos permitidos» pasa a «Dominios permitidos» con un
`RENAMED` y un `MODIFIED` del mismo texto, más un escenario del proveedor
público nombrado en la lista. El resto de los requisitos de
`account-invitations` no cambia.

### D3. Producción

El valor previsto, `wpify.app,lidr.co,auntap.com,gmail.com`, se documenta
como pendiente de que Pablo lo aplique en Render. Por P-67, guardar una
lista sin `wpify.app` o sin `lidr.co` revoca para siempre sus
invitaciones pendientes. El cambio rige después del siguiente despliegue o
reinicio, y la lista se reconcilia en la siguiente operación de
invitación.

## Risks / Trade-offs

- **Proveedor público:** con `gmail.com`, una administradora puede invitar
  a cualquier cuenta de Gmail. El control pasa a ser solo quién invita y a
  quién; la invitación sigue siendo de una administradora activa, con
  confirmación previa.
- **Datos de prueba:** las pruebas usan direcciones ficticias de
  `auntap.com` y `gmail.com`, fuera de `example.test`, porque el pedido
  es sobre esos dominios. El correo queda capturado en la prueba y no se
  envía.

## Registro

- **Pruebas primero:** las 6 pruebas nuevas (1 de modelo y 5 de
  peticiones) pasaron desde la primera corrida, porque protegen
  comportamiento existente: no hacía falta cambiar código.
- **Verificación local:** ver la tarea 3.1.
- **Publicación (4.1):** commit `6ceefd7` (M877) y CI [48388980124](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48388980124) en `success`
  al primer intento, con 827 ejemplos y 0 fallos en `test`, según Pablo
  (M879).
- **Despliegue (4.2):** diferido al despliegue final conjunto (M879). La
  variable de producción no está aplicada y GL-30 no está desplegado.
- **Archivo (4.3, M879):** `openspec validate --all --strict` dio 28 de 28
  antes del archivo y 27 de 27 después. Delta aplicado a
  `account-invitations`: 1 renombrado y 1 modificado. La spec ya existía,
  así que no quedó un `Purpose` provisorio; el vigente ya habla de los
  dominios permitidos y no se cambió.
- **Pendiente:** aplicar la variable en Render, conservando `wpify.app` y
  `lidr.co`, y el despliegue final conjunto, a cargo de Pablo.
