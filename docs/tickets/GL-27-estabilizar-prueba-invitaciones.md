# GL-27. Estabilizar la prueba de sistema de invitaciones

> Ticket de mantenimiento de T1.2 de [GL-04](GL-04-administracion-personas-asignaciones.md),
> como [GL-20](GL-20-estabilizar-prueba-sistema-t1-3.md). GL-27 es el
> siguiente ID libre después de GL-26: no aparece en el repositorio, los
> cambios de OpenSpec, las ramas ni el historial. Como GL-20, no se suma al
> [plan de la entrega final](../plan-entrega-final.md) y no tiene cambio de
> OpenSpec: toca solo una prueba y no cambia requisitos.
> **Estado (09/12/2026): publicado, con el CI remoto en verde al primer
> intento.** Pedido por Pablo (M842). Commit `65d59e5` y CI
> [48293159307](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48293159307)
> en `success` (M843 y M844). **Ampliación (09/12/2026, M860):** los
> otros dos ejemplos con envíos sin Turbo, publicada en `643b6a1` con el
> CI [48369908997](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369908997) en `success` (M861 a M865).

## Problema

El ejemplo «muestra la confirmación, invita y vuelve al listado» de
`spec/system/account_invitations_spec.rb` (variantes `[1:1]` a 1280 px y
`[1:2]` a 375 px) falla de forma intermitente con:

```text
Selenium::WebDriver::Error::UnknownError:
  unknown error: unhandled inspector error:
  {"code":-32000,"message":"Node with given id does not belong to the document"}
```

En el CI del commit documental `234a357` (cierre de GL-26), el intento 1
del run
[48282354432](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48282354432)
falló solo en `test`, con 793 ejemplos y 1 fallo en `[1:2]` (M835 y M836).
El intento 2, que reintentó solo `test` (M837), pasó con 793 ejemplos y 0
fallos (M838 a M841). El commit no cambiaba código ni pruebas, y su padre
`cd9bdf3`, con el mismo código, había pasado el CI. Por eso se trata como
una intermitencia probable, no como un fallo funcional confirmado. La
variante `[1:1]` ya figuraba como intermitente en GL-22.

## Causa probable

La misma carrera de Selenium que GL-20. Los formularios de invitación
tienen Turbo desactivado (`data: { turbo: false }`): cada envío carga un
documento nuevo. Las aserciones que siguen usan filtros de texto
(`have_css(..., text:)`, `have_text`); si toman un nodo del documento
anterior y el documento cambia antes de leerlo, Chrome devuelve ese
`UnknownError`, que Capybara 3.40 no reintenta. En local se reprodujo con
el mismo mensaje.

## Ajuste

Solo en el ejemplo afectado de `spec/system/account_invitations_spec.rb`,
con el patrón de GL-20: después de «Revisar la invitación» y de
«Confirmar e invitar», la prueba espera primero algo que solo tiene el
documento nuevo (el título «Confirmar la invitación» y el aviso «Invitación
enviada a …»), con una búsqueda XPath y `visible: :all`, sin consultas por
nodo. Las aserciones funcionales siguen iguales. Sin esperas fijas ni
reintentos.

## Exclusiones

- Código de la aplicación: el comportamiento no cambia.
- Los otros ejemplos del archivo. «Corregir los datos vuelve al formulario»
  tiene la misma carrera (ver Evidencia) y queda como pendiente aparte.
  Se sumó después, a pedido de Pablo (ver «Ampliación»).
- OpenSpec y el plan.

## Evidencia (local, 09/12/2026)

- **Antes del ajuste:** 4 corridas con fallas de 80 de `[1:1,1:2]` (3 en
  `[1:1]` y 1 en `[1:2]`), todas con el mismo `UnknownError`.
- **Después del ajuste:**
  - `[1:1,1:2]`: 200 de 200 corridas en verde (400 ejemplos);
  - archivo completo: 9 de 10 en verde; la corrida restante falló en otro
    ejemplo, «Corregir los datos» (línea 61), fuera de este ajuste;
  - ese ejemplo, aislado: 1 corrida con fallas de 40, con el mismo
    `UnknownError`;
  - `bin/ci` en código 0, con 793 ejemplos y 0 fallos;
  - `openspec validate --all --strict`: 26 de 26.

## Publicación (09/12/2026)

- **Commit (M843):** `65d59e5d7c3c2b16c8359fe6f58cc67e99cf6bc6`
  («test(gl-27): estabilizar prueba de sistema de invitaciones»), sobre
  `234a357`, con la prueba, este ticket y los registros de prompts.
- **Publicación (M843):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, sin force y sin `origin`,
  con la cuenta `pablo-wpify`; después se restauró `ppeuscovich-collab`.
- **CI [48293159307](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48293159307) (M844, con M845 y M846):**
  `success` al primer intento, con `scan_ruby`, `scan_js`, `lint` y
  `test` en verde y 793 ejemplos y 0 fallos, según el resultado informado
  por Pablo (M848).
- **Alcance de esta evidencia:** es la primera corrida remota con el
  ajuste. La evidencia de estabilidad adicional sigue siendo la local: 200
  de 200 corridas de `[1:1,1:2]`.

## Ampliación: los otros dos ejemplos (09/12/2026, M860)

Pedida por Pablo en M860, después del plan de M859. Mismo patrón, solo en
`spec/system/account_invitations_spec.rb`, sin cambios de código, esperas
fijas ni reintentos:

- **«Corregir los datos» vuelve al formulario con los datos (línea
  61):** espera el título «Confirmar la invitación» después de «Revisar la
  invitación» y el título «Invitar una cuenta» después de «Corregir los
  datos».
- **Corrige el correo de una cuenta invitada (línea 72):** espera el
  título «Confirmar la corrección» después de «Revisar la corrección» y el
  aviso «Correo corregido. Invitación enviada a …» después de «Confirmar y
  enviar».

**Evidencia local, antes del ajuste (corridas aisladas):**

- «Corregir los datos»: 2 corridas con fallas de 80, con el mismo
  `UnknownError` («Node with given id does not belong to the document»).
- «Corrige el correo»: **no se reprodujo**, con 0 fallas en 80 corridas y
  0 en otras 80 con todos los núcleos de la CPU ocupados. El ajuste en ese
  ejemplo es preventivo: tiene los mismos dos envíos sin Turbo seguidos de
  aserciones con filtro de texto.

**Evidencia local, después del ajuste:**

- los dos ejemplos juntos (`:61:72`): 200 de 200 corridas en verde (400
  ejemplos);
- archivo completo: 20 de 20 corridas en verde (120 ejemplos);
- `bin/ci` en código 0, con 821 ejemplos y 0 fallos, junto con GL-29;
- `openspec validate --all --strict`: 27 de 27, con el cambio de GL-29
  activo.

**Publicación de la ampliación (09/12/2026):**

- **Commit (M861):** `643b6a191158e5ad322aa8044ef0ef0d45d805fc`
  («test(gl-27): estabilizar los otros ejemplos de invitaciones sin
  Turbo»), sobre `75d7255`, con la prueba, este ticket, el README de
  mantenimiento de pruebas, M843, M844 y M848 y solo la fila
  «Mantenimiento de pruebas» de `prompts.md`.
- **Publicación (M861):** push fast-forward `75d7255..643b6a1` en
  `growth-log-publico/feature/entrega-final-pp`, sin force y sin `origin`,
  con `pablo-wpify`; después se restauró `ppeuscovich-collab`. GL-29 se
  publicó a continuación en `4ecc443`.
- **CI [48369908997](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369908997) (M863 y M864):** `success` al primer intento, con
  `scan_ruby`, `scan_js`, `lint` y `test` en success y 818 ejemplos y 0
  fallos, según el resultado informado por Pablo (M865). El CI de
  `4ecc443` también pasó, con 821 ejemplos.
- **Alcance de esta evidencia:** es la primera corrida remota con la
  ampliación; la evidencia de estabilidad adicional sigue siendo la
  local (200 de 200).
- **Enlace:** en `643b6a1`, el README de mantenimiento de pruebas enlaza a
  la etapa de GL-29, que recién existe desde `4ecc443`.

## Pendiente

- Ninguno propio de GL-27.
