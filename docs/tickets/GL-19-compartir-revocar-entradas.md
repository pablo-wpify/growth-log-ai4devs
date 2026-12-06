# GL-19. Compartir y revocar una entrada lista

> Ticket propuesto de la entrega final de Growth Log. Lugar en la
> secuencia: [plan de la entrega final](../plan-entrega-final.md), única
> fuente de la secuencia de esta entrega, donde figura en la fila 8.
> Cambio de OpenSpec, archivado:
> [`2026-12-06-gl-19-compartir-revocar-entradas`](../../openspec/changes/archive/2026-12-06-gl-19-compartir-revocar-entradas/proposal.md).
> **Estado (06/12/2026): publicado, con el CI remoto en verde, y
> archivado.** `bin/ci` local con 699 ejemplos y 0 fallos, conformidad
> visual de Pablo (tarea 3.2), commit `46e0ff4` y CI [47676809546](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47676809546) en `success`
> (tarea 4.1), y archivado en M650 (tarea 4.2). El cierre se publicó en
> `88aecf7`; su CI [47679090270](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47679090270) falló en el intento 1
> solo en `test`, por una falla intermitente de Selenium en una prueba de
> sistema de T1.3, y pasó en el intento 2, al reintentar solo ese job.
> El seguimiento se publicó en `bf109b0`, con el CI
> [47706478202](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47706478202) en verde al primer intento.
> Decisiones P-79 a P-87 resueltas por Pablo (06/12/2026).

## Origen

- Anexo G, **I4** («Compartir y revocar, con fin de asignación y
  reasignación»), tareas T4.1 a T4.6. Este ticket es el **primer
  incremento vertical** de I4: T4.1, T4.3, T4.4, T4.6 y el efecto de
  T4.5 sobre las comparticiones.
- Tabla «Diferido» del [plan de la entrega 2](../plan-entrega-2.md),
  filas «Compartir y revocar por el autor; nombres de otros líderes» y
  «Terminar asignaciones y reasignar» (I4, sin ID).
- Decisiones vigentes: D2, AM-1 y AM-3 (Anexo C); ADR-4 (Anexo D); PP-2,
  PP-4, PP-5 y PP-9 (Anexo A); mock 3 (Anexo E).

## Problema

Hoy cada líder ve solo sus entradas (spec `authorization`, «Lectura de
entradas por autoría»: «compartir no existe en este cambio»). Dos líderes
que acompañan a la misma persona no pueden mostrarse evidencia, y el
resumen de cada uno queda limitado a lo propio (4.2, 4.3 y 4.12 parciales).

## Objetivo

El autor de una entrada lista, con asignación activa, la comparte con otro
líder que acompaña actualmente a la misma persona; el destinatario la lee
en el detalle, en la cronología y en el resumen de su ficha, sin editarla
ni reenviarla; el autor la revoca. Terminar la asignación del
destinatario le quita la lectura, y reasignarlo no se la devuelve.

## Ya definido (no se decide en este ticket)

| Regla | Fuente |
|---|---|
| Solo el autor comparte, solo entradas propias y **listas**; un borrador no se comparte | D2, PP-4, PP-5, 3.9 |
| Compartir exige que el autor tenga **asignación activa** con la persona | PP-2, PP-5, 3.10 |
| Se comparte **de a un destinatario**: un líder con **cuenta activa** y **asignación activa** con la misma persona, distinto del autor | D2, PP-5, 5.6 |
| El destinatario **lee** (autor, fecha y todos los campos) y **no edita ni vuelve a compartir**, tampoco por URL directa | D2, PP-5, 4.8, 4.10, 5.9, PT-2 |
| El destinatario lee **mientras** su cuenta siga activa, mantenga la asignación y la compartición no esté revocada | PP-5 |
| **Revocar** registra `revoked_at` y quién revocó (el motivo de ADR-4 lo exige AM-3 para la revocación administrativa); quita el permiso en las siguientes consultas; no retira lo ya leído | D2, AM-3, ADR-4, 5.7, PT-3 |
| Revoca el **autor, aun sin asignación**; la revocación administrativa (AM-3) es I8 | PP-5, PP-9, AM-1, 5.12 |
| **Terminar la asignación del destinatario** le quita la lectura; una **reasignación no la devuelve**: el autor debe compartir otra vez | D2, 1.9, 5.10, PT-4 |
| El autor sin asignación sigue leyendo lo propio, no comparte, sí revoca | AM-1, PP-9, 3.10, PT-11 |
| Una fila por entrada y destinatario, con revocación | ADR-4 (decidido por D2 y AM-3) |
| El resumen, la cronología y los conteos incluyen solo lo que la cuenta puede ver: lo propio y lo compartido con ella | PP-6, 1.15, 4.2, 4.12, 4.13 |
| Se distingue lo propio de lo compartido | 4.3; P-39 dejó las etiquetas de origen para el ticket de compartir |
| Administrar no da lectura de entradas ni permite crear comparticiones | PP-8, 1.10 |

## Decisiones de Pablo (06/12/2026)

Detalle en el
[diseño](../../openspec/changes/archive/2026-12-06-gl-19-compartir-revocar-entradas/design.md):

- **P-79.** Cada compartición queda ligada a la asignación activa concreta
  del destinatario. Al terminarla, pierde el acceso; una reasignación no
  lo restaura y hace falta compartir de nuevo. Resuelve la propuesta
  adicional de ADR-4, bloqueante de I4.
- **P-80.** Con la persona inactiva no se lee ni se comparte. Al
  reactivarla, la lectura vuelve solo si siguen vigentes la asignación y
  la compartición.
- **P-81.** El autor revoca sin motivo; el motivo de la revocación
  administrativa (AM-3) queda para I8.
- **P-82.** El destinatario ve la versión vigente, sin copias.
- **P-83.** Selector de un destinatario por acción en el detalle de la
  entrada; la revocación pide confirmación.
- **P-84.** «Lista · compartida con N» para el autor y «Compartida por
  <Autor> · solo lectura» para el destinatario.
- **P-85.** Sin T4.2: la ficha no muestra a los otros líderes; el selector
  del detalle muestra solo los destinatarios elegibles.
- **P-86.** El autor revoca desde el detalle de su entrada, también sin
  asignación.
- **P-87 (precisión de D2 y ADR-4, confirmada por Pablo).** Cada acción
  comparte con una sola persona, pero una entrada puede tener varias
  comparticiones vigentes independientes, cada una ligada a su asignación
  y revocable por separado.

## Alcance propuesto

- Tabla de comparticiones con revocación, ligada a la asignación del
  destinatario (T4.1, P-79).
- Compartir con un destinatario por acción y revocar con confirmación
  desde el detalle de una entrada lista propia (T4.3 y T4.4, P-83 y P-86).
- Lectura por compartición, en la versión vigente, en el detalle, la
  cronología y el resumen de la ficha y en el conteo del listado
  «Personas» (T4.6), con las etiquetas de P-84; sin lectura ni
  compartición con la persona inactiva (P-80).
- Efecto del fin de asignación y de la reasignación sobre las
  comparticiones (T4.5: terminar y reasignar ya existen desde GL-04).
- Pruebas primero, incluidas las del actor que no debe acceder, por URL
  directa (PT-2, PT-3, PT-4 en ficha, resumen y detalle).

## Exclusiones

- Feed y filtros (I6): PT-3 y PT-4 se completan allí.
- Revocación administrativa (I8, AM-3) y consulta de comparticiones desde
  la administración.
- Vista mínima del autor sin asignación (I5).
- Nombres de los otros líderes en la ficha (T4.2, P-85).
- Motivo de la revocación (P-81; queda para I8).
- Compartir con grupos o con «todos los líderes» (descartado en ADR-4).

## Criterios del Anexo A que cubre

3.9, 4.8, 4.9, 4.10, 5.6, 5.7 (sin el feed), 5.9, 5.10 (sin el feed),
5.12; 1.9, 1.15, 4.2, 4.3, 4.12 y 4.13 en su rama de compartidas; PT-2,
y PT-3 y PT-4 en ficha, resumen y detalle.

## Dependencias

- GL-04 T1.3 (asignaciones con terminar y reasignar), GL-06, GL-07 y
  GL-15 (entradas, detalle, resumen y cronología), archivados.
- GL-18 (persona inactiva con asignaciones conservadas), archivado: afecta
  a P-80.
- P-79 resolvió la propuesta adicional de ADR-4 que el Anexo G marcaba
  como bloqueante de I4.

## Riesgos

- **Fuga por una regla de corte mal implementada:** si la lectura no
  comprueba la asignación ligada (P-79), una reasignación podría
  reactivar comparticiones anteriores, contra D2.
- **Etiquetas confusas** entre «lista» y «compartida» (spec
  `feedback-capture`, «Textos que separan "lista" de "compartida"»).
- **Autor sin asignación:** revoca desde el detalle (P-86), al que llega
  por URL directa mientras no exista la vista de I5.
