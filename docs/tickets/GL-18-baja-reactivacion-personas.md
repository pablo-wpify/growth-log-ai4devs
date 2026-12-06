# GL-18. Baja y reactivación de personas

> Ticket propuesto de la entrega final de Growth Log. Lugar en la
> secuencia: [plan de la entrega final](../plan-entrega-final.md), única
> fuente de la secuencia de esta entrega, donde figura en la fila 7 de la
> secuencia (tarea 0.5).
> Cambio de OpenSpec, archivado:
> [`2026-12-06-gl-18-baja-reactivacion-personas`](../../openspec/changes/archive/2026-12-06-gl-18-baja-reactivacion-personas/proposal.md).
> **Estado (06/12/2026): publicado y archivado.** Decisiones P-74 a P-78
> resueltas por Pablo. Implementado en M608, con `bin/ci` en código 0, con
> 662 ejemplos y 0 fallas; conformidad visual de Pablo (tarea 3.2, M610),
> con observaciones menores no bloqueantes. Publicado en `935b5e9` con el
> CI [47661073034](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47661073034) en verde (4.1) y
> archivado en M619 (4.2). El cierre se publicó en `2434dcc`; su CI
> [47663926737](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47663926737) falló en el intento 1
> solo en `test`, por una falla intermitente de Selenium en una prueba de
> sistema de T1.3, y pasó en el intento 2, al reintentar solo ese job.

## Origen

- Anexo G, I7, tarea **T7.1** («baja y reactivación de personas»),
  criterios **1.6, 1.7 y 1.14**; depende solo de T1.3, cerrada en GL-04.
- Tabla «Diferido» del [plan de la entrega 2](../plan-entrega-2.md)
  (fila «Baja de personas, desactivar cuentas…», I7, sin ID). Este ticket
  toma solo la baja y la reactivación de personas; desactivar cuentas, el
  último administrador y la doble función siguen diferidos.
- Inventario de funcionalidad faltante de la entrega final (06/12/2026):
  T7.1 es el incremento funcional más chico disponible.

## Problema

Una administradora puede crear y editar personas (GL-04, T1.3), pero no
darlas de baja ni reactivarlas. La columna `people.active` existe, y las
reglas de lectura ya tratan a una persona inactiva (fuera de «Personas»,
ficha de líder en 404, el autor conserva la lectura de sus entradas, no se
le asignan líderes). Lo único que falta es la acción en la interfaz: hoy
el estado solo cambia por procedimientos internos.

## Objetivo

Desde la ficha de administración, una administradora activa da de baja a
una persona activa y reactiva a una inactiva, sin borrar a la persona ni
su historial y sin leer feedback.

## Criterios del Anexo A que cubre

- **1.6.** Cuando doy de baja a una persona, deja de aparecer en los
  listados y conserva su historial. *(PP-8)*
- **1.7.** Dado que hay personas inactivas, cuando las busco en la vista de
  administración, puedo verlas y reactivarlas. *(PP-8)*
- **1.14.** En «Personas» veo solo las personas activas que tengo
  asignadas. Ya está cumplido por `PersonPolicy::Scope` y la spec
  `people-browsing`; este ticket lo verifica después de una baja y de una
  reactivación hechas por la interfaz.

## Qué ve y puede hacer cada rol

| Rol | Persona activa | Persona inactiva |
|---|---|---|
| Administradora activa (vista de administración) | la ve en el listado como «Activa»; en su ficha, «Dar de baja», con confirmación del navegador | la ve en el listado como «Inactiva»; en su ficha, «Reactivar» y el aviso vigente de que sus líderes no acceden |
| Líder con asignación activa | la ve en «Personas» y abre su ficha | no la ve en «Personas»; su ficha responde 404, también por URL directa (vigente); al reactivarla, vuelve a verla porque su asignación se conservó |
| Autor de entradas sobre la persona | crea y edita según las reglas vigentes | conserva la lectura de sus entradas por URL directa; no crea ni edita (vigente, PP-9) |
| Cualquier cuenta no administradora | las rutas de baja y reactivación responden 404 y no cambian nada (regla vigente de `authorization`) | igual |

## Alcance

- Acciones «Dar de baja» y «Reactivar» en la ficha de administración, con
  rutas propias bajo `/administracion`, autorización y alcance en cada
  acción.
- El estado ya se muestra en texto en el listado y en la ficha
  («Activa» / «Inactiva», spec `people-administration`); no cambia.
- Pruebas primero: política y peticiones (también el actor que no debe
  poder), comportamiento, privacidad (la administración no lee feedback) y
  sistema a 1280 y 375 px.

## Exclusiones

- Desactivar cuentas, proteger al último administrador y la doble función
  (T7.2 a T7.4).
- La vista mínima del autor sin asignación o de una persona inactiva (I5,
  T5.1).
- Borrar personas o entradas.
- Cambios de esquema y registro de quién y cuándo dio de baja (P-77).
- Un filtro de activas o inactivas en el listado de administración (P-76).
- Terminar o borrar asignaciones al dar de baja (P-74).

## Decisiones de Pablo (06/12/2026)

Detalle en el
[diseño](../../openspec/changes/archive/2026-12-06-gl-18-baja-reactivacion-personas/design.md):

- **P-74.** Dar de baja conserva las asignaciones activas, sin borrar
  asignaciones ni entradas. Al reactivar, los líderes con asignación activa
  recuperan la visibilidad que les corresponde.
- **P-75.** Confirmación del navegador solo para «Dar de baja»; reactivar
  no la pide.
- **P-76.** Sin filtro: el listado de administración ya incluye personas
  activas e inactivas con su estado.
- **P-77.** Sin registro de quién y cuándo, y sin migración.
- **P-78.** Rutas `PATCH /administracion/personas/:id/baja` y
  `PATCH /administracion/personas/:id/reactivar`, con los botones en la
  ficha de administración y los avisos del diseño.

## Criterios de aceptación

Son los del delta de `people-administration` del cambio:

- **CA1.** Una administradora da de baja a una persona activa desde su
  ficha, después de confirmar en el navegador; la persona queda inactiva,
  se conserva con sus asignaciones activas y su historial, y el listado y
  la ficha muestran «Inactiva».
- **CA2.** Una administradora reactiva a una persona inactiva desde su
  ficha, sin confirmación; la persona queda activa y se le puede volver a
  asignar líderes.
- **CA3.** Dar de baja a una persona ya inactiva, o reactivar a una ya
  activa, no cambia nada y vuelve a la ficha sin error.
- **CA4.** Un líder, también si tiene asignada a la persona, recibe 404 en
  las rutas de baja y reactivación, y la persona no cambia.
- **CA5.** Después de la baja, la persona deja de aparecer en «Personas» de
  sus líderes y su ficha de líder responde 404; el autor conserva la
  lectura de sus entradas. Después de la reactivación, los líderes con
  asignación activa vuelven a verla en «Personas» y a abrir su ficha.
- **CA6.** Ninguna acción lee ni muestra feedback.
- **CA7.** A 375 px, la ficha no se desplaza horizontalmente y los botones
  miden al menos 44 px.

## Dependencias

- **Única dependencia:** T1.3 de GL-04 (`people-administration`,
  `AdministrationPolicy`), archivada. En el Anexo G, T7.1 depende solo de
  T1.3.
- **Antecedentes, no dependencias:** GL-03 y GL-05, archivados, aportan el
  alcance de personas y el estado activo que GL-18 reutiliza.

## Riesgos

- **Reactivar devuelve el acceso de golpe**, porque las asignaciones
  siguieron activas durante la baja (P-74). Mitigación: el aviso de la
  ficha y del resultado lo dice.
- **Baja por error:** mitigada por la confirmación del navegador (P-75).
- **Sin trazabilidad** de quién dio de baja (P-77).
