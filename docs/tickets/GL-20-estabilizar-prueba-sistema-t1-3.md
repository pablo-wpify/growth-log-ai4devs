# GL-20. Estabilizar la prueba de sistema de T1.3 en pantalla angosta

> Ticket de mantenimiento de T1.3 de [GL-04](GL-04-administracion-personas-asignaciones.md),
> separado de GL-19. GL-20 es el siguiente ID libre después de GL-19: no
> aparece en el repositorio, los cambios de OpenSpec, las ramas ni el
> historial. Por indicación de Pablo, este ticket no se suma todavía al
> [plan de la entrega final](../plan-entrega-final.md).
> Sin cambio de OpenSpec: toca solo una prueba y no cambia requisitos.
> **Estado (06/12/2026): publicado, con el CI remoto en verde.** Commit
> `5b7f40e` y CI [47715080380](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47715080380) en `success` al
> primer intento (M681).

## Problema

La prueba de sistema
`spec/system/people_administration_spec.rb[1:4]` («a 375 px crea una
persona, le asigna un líder y termina la asignación») fallaba de forma
intermitente con:

```text
Selenium::WebDriver::Error::UnknownError:
  unknown error: unhandled inspector error:
  {"code":-32000,"message":"Node with given id does not belong to the document"}
```

Falló en el intento 1 del CI del cierre de GL-18
([47663926737](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47663926737))
y en el intento 1 del CI del cierre de GL-19
([47679090270](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47679090270));
en los dos casos pasó al reintentar solo `test`.

## Causa

Una carrera de Selenium durante navegaciones completas. Los formularios de
personas y de asignación tienen Turbo desactivado (`data: { turbo: false }`):
al enviarlos, el navegador carga un documento nuevo. Si una aserción toma
un nodo del documento anterior (para leer su texto o su visibilidad, o
para armar el mensaje de una búsqueda que lo encontró) y el documento
cambia antes de consultarlo, Chrome devuelve ese `UnknownError`, que
Capybara 3.40 no reintenta. Las fallas reproducidas en local ocurrieron en
las aserciones que siguen a esos envíos.

## Ajuste

Solo en `spec/system/people_administration_spec.rb`: después de cada uno
de los cuatro envíos sin Turbo del ejemplo (dos «Guardar» y dos «Asignar»),
la prueba espera primero algo que solo tiene el documento nuevo (el error
del nombre, el título con el nombre de la persona o el líder recién
asignado), con una búsqueda XPath y `visible: :all`. En el documento
anterior esa búsqueda no encuentra nada, así que no consulta nodos viejos;
cuando encuentra, el documento nuevo ya está cargado y las aserciones
siguientes lo leen a él. Sin esperas fijas ni reintentos.

## Exclusiones

- Código de la aplicación: el comportamiento no cambia.
- Otros specs, GL-19, OpenSpec y el plan.

## Evidencia (local)

- **Antes del ajuste:** 8 fallas en 80 corridas de `[1:4]`.
- **Después del ajuste:**
  - `[1:4]` (375 px): 180 de 180 corridas en verde;
  - `[1:3]` (1280 px): 30 de 30;
  - archivo completo: 10 de 10;
  - `bin/ci` en código 0, con 699 ejemplos y 0 fallos.

## Publicación (06/12/2026)

- **Commit (M677):** `5b7f40e4cb577f94aa77544886e1faa6796c510a`
  («test(gl-20): estabilizar prueba de sistema de T1.3»), sobre `49b14ba`.
- **Publicación (M678):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, sin force, con la cuenta
  `pablo-wpify`; después se restauró `ppeuscovich-collab`.
- **CI [47715080380](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47715080380) (M679 y M680):** `success` al
  primer intento, con `scan_ruby`, `scan_js`, `lint` y `test` en verde. No
  se consultaron los registros de `test`; no se informa la cantidad de
  ejemplos remotos.
- **Alcance de esta evidencia:** es la primera corrida remota con el
  ajuste. La evidencia de estabilidad sigue siendo la local: 180 de 180
  corridas de `[1:4]` a 375 px.

El registro de pedidos está en
[mantenimiento de pruebas](../prompts/mantenimiento-pruebas/README.md).
