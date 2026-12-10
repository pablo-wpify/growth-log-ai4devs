# GL-25. Feed y filtros (I6, T6.1 y T6.2)

> Ticket de la entrega final de Growth Log. GL-25 es el siguiente ID libre
> después de GL-24: no aparece en el repositorio, los cambios de OpenSpec,
> las ramas ni el historial. Cambio de OpenSpec:
> [`gl-25-feed-y-filtros`](../../openspec/changes/archive/2026-12-08-gl-25-feed-y-filtros/proposal.md),
> archivado (M823).
> **Estado (09/12/2026): publicado en `5adb46f`, con el CI remoto en verde
> según Pablo ([48213696649](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48213696649), 773 ejemplos y 0
> fallos; tarea 4.1), y archivado. Desplegado después en `66247bc`,
> según Pablo.**
> Pedido por Pablo («Implementemos I6 del Anexo G: T6.1 (feed) y T6.2
> (filtros)»), con documentación SDD e implementación en el mismo paso.
> P-95 a P-97 son respuestas de Pablo a una sola consulta del asistente.
> Conformidad visual de Pablo a 1280 px sobre las capturas del feed y de
> los filtros de la ficha (M819); el móvil no se revisó. Pablo había
> decidido no desplegarlo para esta entrega (M823); **después, según
> Pablo, el deploy final de Render llegó a `66247bc`, que lo incluye**
> (fecha del deploy no verificada). La comprobación en Render no está
> registrada. El cambio está archivado.

## Problema

El líder no tiene dónde recorrer todo lo que puede ver: cada entrada vive
en la ficha de su persona, y la ficha no permite filtrar. I6 completa el
flujo principal del MVP con «Feedback» y los filtros.

## Fuente

- **Anexo G, I6:** «el líder explora en «Feedback» lo que puede ver, con
  filtros en el feed y en la ficha»; sin decisiones nuevas que lo bloqueen.
- **T6.1:** feed con alcance, orden y paginación; criterios 4.11, 5.1, 5.3,
  5.4, 5.5, 5.7, 5.8 y 5.10; depende de T3.1 y T5.1; aceptación: excluye
  borradores ajenos, privadas ajenas, comparticiones revocadas y las de
  asignaciones terminadas, y completa PT-3 y PT-4 con la rama del feed.
- **T6.2:** filtros sin recargar en el feed y en la ficha; criterios 4.6,
  4.7 y 5.2; depende de T6.1; aceptación: los filtros solo devuelven
  entradas visibles y se pueden limpiar.
- **Mock 4 (Anexo E)** y **GL-13** (sección 7.6 del diseño): destino
  «Feedback» en la cabecera, más recientes primero, filas con persona,
  fecha, señal, dimensión, estado y texto, paginación. Los filtros por
  origen y persona quedaban sin decidir.

## Resuelto con lo existente

- Qué entradas entran: el alcance de entradas de GL-19 (propias y
  compartidas vigentes, con P-79 y P-80), que ya cumple 4.11, 5.4, 5.5,
  5.7 y 5.10.
- Etiquetas de estado: las de la spec `feedback-capture` (P-84), en lugar
  de las del mock.
- Enlaces: detalle siempre; ficha solo con asignación activa (5.3), con el
  alcance de personas de GL-03.
- Filtros de la ficha: el patrón de GL-14 (controles en el navegador,
  ocultos sin JavaScript, «Limpiar filtros»).

## Decisiones de Pablo (08/12/2026, respuestas a la consulta del asistente)

- **P-95. Filtros del feed.** Solo estado, señal y dimensión, como 4.6 y
  5.2. Sin filtros por origen ni persona.
- **P-96. Filtros de la ficha.** Recortan solo la cronología; el resumen
  por dimensión no cambia.
- **P-97. Paginación.** 20 entradas por página, con «Anterior»,
  «Siguiente» y «Página N de M», conservando los filtros.

## Alcance

- Ruta `/feedback` y destino «Feedback» en la cabecera.
- Feed con alcance, orden, estado por defecto, filtros sin recargar y
  paginación.
- Filtros de la cronología de la ficha.
- Specs: `feedback-feed` (nueva), `people-browsing` y `visual-language`.

## Exclusiones

- I7 a I9; revocación administrativa (I8).
- Filtros por origen o persona (P-95) y cambios en el resumen (P-96).

## Criterios de aceptación

- **CA1.** El feed muestra solo entradas propias y listas compartidas
  vigentes; nunca privadas ni borradores ajenos, revocadas ni de
  asignaciones terminadas (PT-3 y PT-4 en el feed).
- **CA2.** Por defecto, solo listas, de la más reciente a la más antigua.
- **CA3.** Los filtros por estado, señal y dimensión devuelven solo
  entradas visibles, se aplican sin recargar la página y se pueden
  limpiar, en el feed y en la ficha.
- **CA4.** 20 por página, con los filtros conservados.
- **CA5.** Cada fila enlaza al detalle y a la ficha solo con asignación
  activa.
- **CA6.** `bin/ci` en código 0 y `openspec validate --all --strict` en
  verde.
