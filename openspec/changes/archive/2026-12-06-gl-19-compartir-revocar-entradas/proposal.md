# Proposal

> **Publicado, con el CI remoto en verde, y archivado (06/12/2026).**
> `bin/ci` local con 699 ejemplos y 0 fallos, conformidad visual de Pablo
> (tarea 3.2), commit `46e0ff4` y CI [47676809546](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47676809546) en `success` (tarea 4.1), y
> archivado en M650 (tarea 4.2). Decisiones P-79 a
> P-87 resueltas por Pablo el 06/12/2026.
> Fuente: `docs/tickets/GL-19-compartir-revocar-entradas.md`.

## Why

Cada líder ve solo sus entradas: la spec `authorization` dice que
«compartir no existe en este cambio». El Anexo G (I4) y D2 piden que el
autor pueda compartir una entrada lista con otro líder que acompaña a la
misma persona, revocarla, y que el fin de la asignación del destinatario
le quite la lectura sin que una reasignación se la devuelva. Las reglas de
privacidad ya están decididas (D2, AM-1, AM-3, PP-2, PP-5, PP-9, ADR-4);
los puntos de diseño quedaron resueltos en P-79 a P-87.

## What Changes

- **Capability nueva `entry-sharing`:** compartir una entrada lista propia
  con un destinatario elegible por acción (P-83), con varias
  comparticiones independientes (P-87); cada una ligada a la asignación
  del destinatario (P-79); lectura de solo lectura de la versión vigente
  (P-82); sin lectura ni compartición con la persona inactiva (P-80);
  revocación por el autor desde el detalle, con confirmación, sin motivo y
  aun sin asignación (P-81, P-86); estados «Lista · compartida con N» y
  «Compartida por <Autor> · solo lectura» (P-84); un borrador no se
  comparte.
- **`authorization`:** el alcance de entradas de una cuenta pasa a incluir
  las compartidas con ella y vigentes, sin lectura con la persona inactiva
  (`MODIFIED` «Lectura de entradas por autoría»).
- **`visual-language`:** el origen se lee en texto también en las
  entradas compartidas (`MODIFIED` «Estado, señal y origen siempre en
  texto»).
- **`feedback-summary`:** resumen y cronología con las entradas visibles
  para la cuenta (propias y compartidas vigentes); «Cronología de entradas
  propias» y «Solo entradas propias» se renombran a «Cronología de
  entradas visibles» y «Solo entradas visibles para la cuenta».
- **`feedback-capture`:** detalle de solo lectura para el destinatario,
  «Dejar de compartir» en el detalle del autor sin asignación, textos que
  separan lo propio de lo recibido y «Registrar la primera» decidido solo
  con las entradas propias.
- **`people-browsing`:** ficha y conteos con las entradas visibles para la
  cuenta; requisito nuevo que separa lo visible (conteos, «Último hecho»,
  orden) de lo propio (borradores y «Registrar la primera»); etiquetas
  nuevas en el aviso de privacidad; la ficha sigue sin compartir y sin la
  lista de otros líderes.
- **No incluye:** feed (I6), revocación administrativa y su motivo (I8),
  vista del autor sin asignación (I5) y los nombres de otros líderes en la
  ficha (T4.2, P-85).

## Capabilities

### New Capabilities

- `entry-sharing`: comparticiones de entradas listas entre líderes que
  acompañan a la misma persona, con revocación.

### Modified Capabilities

- `authorization`: «Lectura de entradas por autoría».
- `visual-language`: «Estado, señal y origen siempre en texto».
- `feedback-summary`: «Resumen por dimensión», «Resumen sin entradas
  listas», «Cronología sin entradas» y los dos requisitos renombrados.
- `feedback-capture`: «Detalle de una entrada propia», «Detalle sin
  acceso a la ficha», «Textos que separan "lista" de "compartida"»,
  «Registrar la primera desde el listado» y «"Registrar la primera"
  decidido con el alcance de la cuenta».
- `people-browsing`: requisito nuevo «Entradas visibles y entradas propias
  en el listado»; «Ficha con datos mínimos», «Solo lectura y sin
  funciones inexistentes», «Aviso de privacidad en la ficha» y «Conteos
  limitados a lo visible para la cuenta».

## Impact

- **Esquema, al implementar:** tabla de comparticiones (una fila por
  entrada y destinatario, con `revoked_at` y `revoked_by_id`, ADR-4), con
  la referencia a la asignación del destinatario (P-79). El motivo de
  ADR-4 queda para la revocación administrativa (I8, P-81).
- **Código, al implementar:** alcance de entradas y `FeedbackEntryPolicy`
  con la lectura por compartición; acciones de compartir y revocar en el
  detalle; resumen, cronología y conteos con lo compartido.
- **Pruebas:** política, peticiones (con el actor que no debe acceder, por
  URL directa), comportamiento, privacidad y sistema.
- **Render y datos:** ninguno.
