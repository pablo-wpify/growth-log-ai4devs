# GL-27. Estabilizar la prueba de sistema de invitaciones

> Ticket de mantenimiento de T1.2 de [GL-04](GL-04-administracion-personas-asignaciones.md),
> como [GL-20](GL-20-estabilizar-prueba-sistema-t1-3.md). GL-27 es el
> siguiente ID libre después de GL-26: no aparece en el repositorio, los
> cambios de OpenSpec, las ramas ni el historial. Como GL-20, no se suma al
> [plan de la entrega final](../plan-entrega-final.md) y no tiene cambio de
> OpenSpec: toca solo una prueba y no cambia requisitos.
> **Estado (09/12/2026): implementado y verificado en local, sin commit.**
> Pedido por Pablo (M842).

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

## Pendiente

- Commit, push y CI remoto, con autorización.
- Estabilizar con el mismo patrón los otros ejemplos del archivo con envíos
  sin Turbo («Corregir los datos» y «corrige el correo de una cuenta
  invitada»), si Pablo lo decide.
