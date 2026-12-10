# GL-24. Autor sin asignación (I5, T5.1)

> Ticket de la entrega final de Growth Log. GL-24 es el siguiente ID libre
> después de GL-23: no aparece en el repositorio, los cambios de OpenSpec,
> las ramas ni el historial. Cambio de OpenSpec:
> [`gl-24-autor-sin-asignacion`](../../openspec/changes/archive/2026-12-08-gl-24-autor-sin-asignacion/proposal.md),
> archivado (M806).
> **Estado (08/12/2026): publicado en `355ed01`, con el CI remoto en verde
> según Pablo ([48183648148](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48183648148), 753 ejemplos y 0
> fallos; tarea 4.1), y archivado. Desplegado después en `66247bc`,
> según Pablo.**
> Pedido por Pablo («Implementemos I5 / T5.1 del Anexo G»), con
> documentación SDD e implementación en el mismo paso, como GL-21 y GL-23.
> Las decisiones P-92 a P-94 son respuestas de Pablo a las preguntas del
> asistente. Conformidad visual de Pablo sobre la captura real de la
> sección (M799). Pablo había decidido no desplegarlo para esta entrega
> (M806); **después, según Pablo, el deploy final de Render llegó a
> `66247bc`, que lo incluye** (fecha del deploy no verificada). La
> comprobación en Render no está registrada. El cambio está archivado.

## Problema

Cuando termina la asignación de un líder con una persona, el líder sigue
siendo autor de sus entradas sobre ella (AM-1), pero no tiene desde dónde
llegar a ellas: la ficha responde 404 y el feed es de I6. El detalle de
cada entrada ya funciona por URL directa, con el nombre de la persona y
sin acciones de escritura salvo «Dejar de compartir» (GL-06, GL-19, P-86).
La spec `feedback-capture` lo registra: «Sin listado: 3.10 y 4.14 quedan
parciales».

## Fuente

- **Anexo G, I5:** «un autor cuya asignación terminó sigue leyendo sus
  entradas con datos mínimos y puede revocar sus comparticiones».
- **T5.1:** «vista mínima del autor sin asignación y revocación sin
  asignación»; procede de MVP-BE-1; criterios 1.9, 3.10, 4.14 y 5.12;
  depende de T4.5; aceptación: «pasa PT-11».
- **Decisiones que bloqueaban I5, resueltas en el Anexo C (C3):** datos
  mínimos del autor sin asignación (AM-1): «nombre de la persona, fecha
  del hecho, estado y su propio texto; sin otros datos de la ficha»;
  motivo del autor al revocar: opcional, que P-81 (GL-19) fijó como
  revocación sin motivo.
- **PT-11:** el autor sigue leyendo sus entradas, también los borradores,
  con datos mínimos; no puede editarlas, marcarlas como listas ni
  compartirlas; puede revocar la compartición; no abre la ficha ni
  entradas ajenas; al reasignarlo vuelve a editar, sin recuperar
  comparticiones que perdió como destinatario.

## Ya cubierto antes de GL-24

- Lectura del detalle propio sin asignación, sin enlace a la ficha ni
  escritura (GL-06, P-24; spec `feedback-capture`).
- Revocación del autor sin asignación, sin motivo (GL-19, P-81 y P-86).
- Al reasignar, la escritura vuelve y las comparticiones perdidas como
  destinatario no (GL-19, P-79).

## Decisiones de Pablo (08/12/2026, respuestas a las preguntas del asistente)

- **P-92. Ubicación.** Una sección en «Personas», debajo del listado:
  «Entradas sobre personas que ya no acompañás», visible solo si hay
  alguna. Cada fila enlaza al detalle de la entrada, nunca a la ficha.
- **P-93. Alcance.** Solo las entradas propias sobre personas con las que
  el autor ya no tiene una asignación activa (AM-1, 4.14, PT-11). Las de
  una persona inactiva con la asignación todavía activa siguen accesibles
  solo por URL directa.
- **P-94. Texto de cada fila.** Nombre de la persona, fecha del hecho,
  estado y los primeros 80 caracteres del contexto, como la cronología de
  la ficha. El texto completo queda en el detalle.

## Alcance

- La sección en «Personas» (`PeopleController#index`).
- Specs `people-browsing` (requisito nuevo) y `feedback-capture` («Detalle
  sin acceso a la ficha» deja de decir que falta el listado).

## Exclusiones

- El feed y los filtros (I6), la revocación administrativa (I8) y los
  cambios de cuentas de I7.
- Sin cambios en la lectura, la escritura, la compartición ni la
  revocación, que ya cumplen 3.10, 5.12 y PT-11.

## Criterios de aceptación

- **CA1.** Con la asignación terminada, «Personas» lista las entradas
  propias sobre esa persona, incluidos los borradores, con nombre de la
  persona, fecha del hecho, estado y contexto recortado, y cada fila
  enlaza solo al detalle de la entrada.
- **CA2.** La sección no muestra rol, equipo ni otros datos de la ficha,
  ni enlaza a la ficha, ni ofrece acciones.
- **CA3.** No lista entradas de otras cuentas, entradas recibidas, ni
  entradas sobre personas con una asignación activa, aunque estén
  inactivas.
- **CA4.** Sin entradas que cumplan la condición, la sección no aparece.
  Al reasignar al autor, sus entradas vuelven a la ficha y salen de la
  sección.
- **CA5.** El recorrido de PT-11 se cumple en la aplicación: lectura con
  datos mínimos desde la sección, sin escritura, con «Dejar de compartir»
  y sin acceso a la ficha.
- **CA6.** `bin/ci` en código 0 y `openspec validate --all --strict` en
  verde.
