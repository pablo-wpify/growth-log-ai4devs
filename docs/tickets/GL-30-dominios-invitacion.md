# GL-30. Dominios de invitación explícitos, incluidos proveedores públicos

> Ticket de la entrega final de Growth Log. GL-30 es el siguiente ID libre
> después de GL-29: no aparece en el repositorio, los cambios de OpenSpec,
> las ramas ni el historial (comprobado el 09/12/2026, M876). Cambio de
> OpenSpec: [`gl-30-dominios-invitacion`](../../openspec/changes/archive/2026-12-09-gl-30-dominios-invitacion/proposal.md),
> archivado (M879).
> **Estado (09/12/2026): publicado en `6ceefd7`, con el CI remoto en verde
> según Pablo, archivado y desplegado en `66247bc`, según Pablo; no se
> verificó si la variable de producción está aplicada.** El despliegue se
> hizo en el despliegue final conjunto (M879).
> Pedido por Pablo (M875); P-114 y el alcance, aprobados por Pablo en M876,
> después de que el asistente señalara el conflicto con P-67.

## Problema

Pablo necesita invitar cuentas de `auntap.com` y de `gmail.com`. La lista
de dominios permitidos es configuración de cada instalación
(`GROWTH_LOG_INVITATION_DOMAINS`) y los dos dominios pasan la validación
de formato, pero P-67 decía «Solo dominios corporativos», y `gmail.com` es
un proveedor público.

## Fuente

- **P-67** (aprobada en M432, M434 y M436): dominios de la configuración,
  revocación permanente al retirar un dominio y estados de la
  configuración.
- **Spec `account-invitations`:** requisito «Dominios corporativos
  permitidos».
- **AM-5:** acceso inicial solo por invitación de una administradora.
- **GL-22:** valor de producción `wpify.app,lidr.co`, según Pablo (M719 y
  M771).

## Alcance

- P-114, que ajusta P-67.
- Renombre del requisito a «Dominios permitidos», con el mismo texto y un
  escenario para un proveedor público nombrado en la lista.
- Pruebas de `auntap.com` y `gmail.com` y del rechazo de `otro.test`,
  `mail.gmail.com` y `gmail.co`.
- Valor previsto para producción en `docs/desarrollo.md`, pendiente de que
  Pablo lo aplique.
- Sin cambios de código.

## Decisión (P-114)

| # | Decisión |
|---|---|
| P-114 | Ajusta P-67: se permiten los dominios incluidos explícitamente en la configuración, también proveedores públicos como `gmail.com`. Así se puede invitar a cualquier cuenta de ese proveedor, siempre por invitación de una administradora. Lo demás de P-67 no cambia: sin dominios no se invita, retirar un dominio revoca para siempre sus invitaciones pendientes, y se mantienen los estados de la configuración |

## Producción (pendiente, a cargo de Pablo)

- **Valor previsto:** `wpify.app,lidr.co,auntap.com,gmail.com` en
  `GROWTH_LOG_INVITATION_DOMAINS` de Render. **No está aplicado ni
  comprobado.**
- **Advertencia:** tiene que conservar `wpify.app` y `lidr.co`. Si la lista
  guardada los pierde, la siguiente operación de invitación revoca para
  siempre sus invitaciones pendientes (P-67).
- Rige después del siguiente despliegue o reinicio.

## Fuera de alcance

- Cambios de código o reglas especiales para proveedores públicos.
- Cambiar la variable en Render, desplegar o comprobar en producción.
- El reporte para 1:1.

## Evidencia (local, 09/12/2026)

- Pruebas nuevas: 1 de modelo y 5 de peticiones; pasaron desde la primera
  corrida, porque protegen comportamiento existente (48 de 48 en
  `spec/models/invitation_domains_spec.rb` y
  `spec/requests/account_invitations_spec.rb`).
- `bin/ci` en código 0, con 827 ejemplos y 0 fallos;
  `openspec validate --all --strict` en 28 de 28 con el cambio activo.

## Publicación y cierre (09/12/2026)

- **Commit (M877):** `6ceefd770a1fdbb030aa9a6d0297c4353f7d9df7`
  («test(gl-30): validar dominios públicos en invitaciones»), sobre
  `59e7b3a`, con 13 rutas de GL-30 y solo su fila de `prompts.md`.
- **Publicación (M877):** push fast-forward `59e7b3a..6ceefd7` en
  `growth-log-publico/feature/entrega-final-pp`, sin force y sin `origin`,
  con la cuenta `pablo-wpify`; después se restauró `ppeuscovich-collab`.
- **CI [48388980124](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48388980124) (M878):** `success` al primer intento, con `scan_ruby`,
  `scan_js`, `lint` y `test` en success y 827 ejemplos y 0 fallos, según
  el resultado informado por Pablo (M879).
- **Despliegue:** diferido al despliegue final conjunto (M879). Según Pablo, el deploy final de Render llegó a `66247bc` desde `feature/entrega-final-pp`, que lo incluye (fecha del deploy no verificada).
  **No se verificó** si la variable de producción está aplicada.
- **Archivo (M879):** cambio archivado en
  [`openspec/changes/archive/2026-12-09-gl-30-dominios-invitacion`](../../openspec/changes/archive/2026-12-09-gl-30-dominios-invitacion/),
  con el requisito «Dominios permitidos» aplicado a `account-invitations`.

## Pendiente

- Verificar que el valor previsto esté aplicado en Render, conservando
  `wpify.app` y `lidr.co`, y comprobar GL-30 allí, a cargo de Pablo. El
  código ya está desplegado en `66247bc`.
