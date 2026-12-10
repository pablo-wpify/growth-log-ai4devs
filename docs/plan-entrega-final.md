# Plan de la entrega final de Growth Log

> **Fuente única y vigente de la secuencia de trabajo de la entrega final.**
> Cada ticket tiene su detalle en `docs/tickets/` y su cambio de OpenSpec.
> Este documento decide qué sigue, en qué orden y con qué alcance. Ningún
> otro documento mantiene una secuencia propia para esta entrega.
>
> **Base:**
> - la propuesta aprobada de la entrega 1 (`propuesta-mvp.md` y
>   `anexos/`), que no se modifica: el Anexo G sigue siendo la referencia
>   de todo el alcance del MVP;
> - el [plan de la entrega 2](plan-entrega-2.md), **cerrado y de solo
>   lectura**. Sus decisiones P-1 a P-33 siguen vigentes en los términos
>   en que quedaron, y su tabla de lo diferido sigue siendo requisito
>   pendiente.
>
> Creado: 15/11/2026 (M254). Actualizado el mismo día con las mejoras
> propuestas del listado «Personas» en GL-13 (M255 y M256) y con su
> separación a GL-14, cuyas decisiones aprobó Pablo (M257 y M258). El
> 16/11/2026 (M261) Pablo decidió las de GL-13, y en M264 autorizó su
> implementación. GL-14 todavía no tiene la aprobación para implementar.
> Actualizado el 17/11/2026 con el cierre de GL-13, su retiro de la
> entrega 2 y la integración del README de la demo (sección 1). El mismo
> día, la tarea T2.1 del Anexo G recibió el ID GL-15 como borrador
> documental, y el 18/11/2026 GL-15 se implementó en local, sin commit
> (sección 2). Ese mismo día se publicó e integró en esta rama, con el CI
> remoto en verde, y el 19/11/2026 se archivó (sección 1). El 20/11/2026
> se actualizó con la revisión del borrador de GL-14 (secciones 1.1, 2 y
> 4), y el 21/11/2026, con la conformidad de Pablo sobre ese borrador
> (tarea 0.4) y la implementación local de GL-14, autorizada en M395
> (secciones 1.1, 2 y 4). El mismo día se agregó GL-16, Ruby 4.0.10, que
> desbloquea `bin/ci` (M398 y M399; secciones 1.1, 2 y 6), y GL-14 y
> GL-16 se publicaron y archivaron (M401). También el 21/11/2026 se
> agregó GL-17, borrador documental de la presentación del listado
> «Personas», con P-54 y P-55 propuestas (M408; secciones 2, 5.4 y 6),
> corregido y validado en M410, revisado por Pablo, que aprobó P-54 y
> P-55 (M415), implementado en local (M417), publicado en `1c2f513` (M424)
> y archivado el 22/11/2026 (M425).
> El 22/11/2026 se agregó el borrador documental de GL-04, limitado a la
> tarea T1.3 (administración de personas y asignaciones), con P-56 a P-63
> propuestas (M429; secciones 2, 5.5 y 6), que Pablo decidió en M440 y
> M441 (28/11/2026).
> El 23/11/2026 se agregó el borrador documental de T1.2 de GL-04
> (invitaciones y alta de cuentas de líderes y administradoras), con P-64
> a P-73 (M431; sección 5.6). Pablo las decidió entre M432 y M436, autorizó
> implementar en M442, y T1.2 quedó implementada en local, con `bin/ci` en
> código 0 desde M443 y su conformidad visual en M445. Se publicó en
> `5ff4380` (M452) y se archivó el 29/11/2026 (M454).
> El 01/12/2026 Pablo aprobó implementar T1.3 (tarea 0.4), que quedó
> implementada y verificada en local, con `bin/ci` en código 0 y su
> conformidad visual (tareas 3.1 a 3.3). El 02/12/2026 se publicó en esta
> rama en `32a48fe`, con el CI [46890045293](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46890045293)
> en verde (4.1), y se archivó en `4fb3dfe`, también publicado, con el CI
> [46939878402](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46939878402) en verde (4.2). En
> ese momento no estaba desplegada en producción. Según el estado
> informado por Pablo el 08/12/2026, T1.2 y T1.3 figuran en el código
> desplegado en Render con `a721699`.
> El 06/12/2026 se agregó GL-18, borrador documental de la baja y la
> reactivación de personas (T7.1 del Anexo G), con P-74 a P-78 decididas
> por Pablo el mismo día (secciones 2, 5.7 y 6). Ese día se implementó y
> verificó en local (M608): `bin/ci` en código 0, con 662 ejemplos y 0
> fallas, y conformidad visual de Pablo (tarea 3.2, M610), con
> observaciones menores no bloqueantes. Se publicó en `935b5e9`, con el CI
> [47661073034](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47661073034) en verde, y se
> archivó (M619).
> El 06/12/2026 se agregó GL-19, borrador documental del primer incremento
> de I4 (compartir y revocar una entrada lista), con P-79 a P-87 decididas
> por Pablo el mismo día (secciones 2, 5.8 y 6). En ese momento estaba
> sin autorización para implementar; el estado vigente figura en la fila 8.
> El 07/12/2026 se agregó GL-21, el encabezado y la jerarquía de la página
> de inicio de sesión, dentro de P-40, pedido por Pablo antes del deploy
> del 09/12 (M688) e implementado en local (secciones 2 y 6).
> El 07/12/2026 se agregó GL-22, la preparación del correo de invitaciones
> en producción para la entrega del 09/12 (M717 y M719). El 08/12/2026 se
> publicó en `d1206a4`, con el envío todavía deshabilitado. La activación
> se publicó en `d7a0590`, y el arreglo del 422 al aceptar, en `a721699`.
> Según Pablo, tras quitar `GROWTH_LOG_DEMO_INSTANCE` de Render, el deploy
> de `a721699` terminó con éxito y una persona invitada activó su cuenta
> (secciones 2 y 6).
> El 08/12/2026 se registró la decisión de Pablo sobre la fecha de la
> entrega (entre el 08/12/2026 y el 09/12/2026), el estado de la demo con
> `a721699`, lo que falta para presentar y el estado vigente de lo
> diferido del MVP (secciones 1, 1.1, 2 y 6). El mismo día se agregó
> GL-23, T4.2 del Anexo G, que se publicó en `6898279` y se archivó sin
> desplegarlo, por decisión de Pablo (secciones 2, 5.9 y 6). También se
> agregó GL-24, I5 del Anexo G, que se publicó en `355ed01` y se archivó
> sin desplegarlo, por decisión de Pablo (secciones 2, 5.10 y 6). También
> se agregó GL-25, I6 del Anexo G, que se publicó en `5adb46f` y se
> archivó sin desplegarlo, por decisión de Pablo (secciones 2, 5.11 y 6).
> El 09/12/2026 se agregó GL-26, I7 del Anexo G (T7.2 a T7.4), que se
> publicó en `71f9876` y se archivó sin desplegarlo, por decisión de Pablo
> (secciones 2, 5.12 y 6). También se agregó GL-28, I8 del Anexo G (T8.1),
> que se publicó en `a6cb857` y se archivó; su despliegue se difiere al
> despliegue final conjunto, por decisión de Pablo (secciones 2, 5.13 y 6).
> También se agregó GL-29, I9 del Anexo G (T9.3 y T9.4), que se publicó
> en `4ecc443` y se archivó; su despliegue se difiere al despliegue final
> conjunto, por decisión de Pablo (secciones 2, 5.14 y 6). También se
> agregó GL-30, dominios de invitación explícitos con P-114, que ajusta
> P-67, que se publicó en `6ceefd7` y se archivó; la variable de
> producción no está aplicada y el despliegue queda para el despliegue
> final conjunto (secciones 2, 5.6, 5.15 y 6). Después, según Pablo, el
> deploy final de Render llegó a `66247bc` desde `feature/entrega-final-pp`
> (fecha del deploy no verificada): GL-23 a GL-30 quedan desplegados. No
> se verificó si la variable de GL-30 está aplicada en Render (secciones
> 2 y 6).

## 1. Punto de partida

- **Rama:** `feature/entrega-final-pp`, creada desde el cierre de la
  entrega 2 (`eabac8e`). Es también la rama de integración de la entrega
  final (decisión de Pablo, 18/11/2026): un cambio queda integrado cuando
  está incorporado y publicado en ella.
- **Hito alcanzado:** «recorrido núcleo» (GL-09). **No** se alcanzó el
  «primer recorrido usable» del Anexo G (I1), que necesita GL-04.
- **Heredado de la entrega 2, sin cerrar:**
  - GL-11 implementado y desplegado, **sin archivar**. Su tarea 3.3, la
    comprobación manual de Pablo, quedó diferida al cierre de esta entrega
    (M245), cuando la interfaz sea definitiva.
  - GL-10 cerrado con la comprobación manual en Render parcial (CA8).
  - Lo diferido al empezar esta entrega: GL-04, I4, I5, I6, I7, I8 e I9
    (plan de la entrega 2, sección 5, «Diferido»). Su estado vigente está
    en la sección 2, «MVP diferido».

### 1.1. Estado al 21/11/2026

- **GL-13:** implementado, verificado y archivado. El archivo del cambio
  de OpenSpec tiene commit en `68f74cc`, en esta rama.
- **GL-13 y la entrega 2:** el PR #8 se mergeó en `feature/entrega-2-pp`
  con `e6fce0b`. Después ese contenido se retiró de esa rama con el
  revert `3dc4e90`, para que la entrega 2 conserve su estado de cierre.
  GL-13 sigue solo en `feature/entrega-final-pp`.
- **PR #9** (archivo de GL-13, de `feature/entrega-final-pp` hacia
  `feature/entrega-2-pp`): cerrado sin merge. Su CI sobre `68f74cc` pasó
  ([43939186173](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43939186173)).
- **README de la demo:** el acceso a la demo y el recorrido sugerido se
  publicaron en la entrega 2 con `13d6c5a`. El README de esta rama los
  incorpora junto con la descripción de la entrega final.
- **P-29 y P-30:** P-29 sigue vigente: las contraseñas demo se configuran
  como variables secretas de Render. P-30 quedó resuelta al publicar en
  el README las credenciales de las dos cuentas demo ficticias.
- **GL-14:** implementado, publicado y archivado el 21/11/2026 (M395 y
  M401): commit `ca2d5da` en esta rama, con el CI remoto en verde
  ([44938564609](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/44938564609)), y archivo con sus deltas aplicados.
- **GL-16:** Ruby 4.0.10, publicado en `d2c6db4` y archivado el
  21/11/2026 (M398 y M401). Brakeman 8.1.1 marcaba Ruby 4.0.9 por
  CVE-2026-132825; el CI remoto de `ca2d5da` instaló 4.0.10 y pasó.
- **GL-15:** la tarea T2.1 («+ Feedback», criterios 2.1, 2.2 y 2.7) está
  implementada, verificada e integrada en esta rama (18/11/2026): commits
  `bb5db27`, `44d91b2`, `fda7c00` y `cebc659`, publicados, con el CI remoto
  en verde sobre `cebc659`
  ([44427603213](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/44427603213)).
  Las decisiones de diseño, la verificación local y la conformidad visual
  de Pablo están registradas en su diseño. Archivado el 19/11/2026 en
  [`2026-11-19-gl-15-formulario-feedback`](../openspec/changes/archive/2026-11-19-gl-15-formulario-feedback/),
  con `openspec validate --all --strict` en 22 de 22; el delta de
  `people-browsing` de GL-14 quedó ajustado a la spec vigente (tarea 4.4).
  Todas sus tareas están completas, incluida la revisión del borrador por
  Pablo (tarea 0.3, 19/11/2026).
- **Demo:** al 21/11/2026 servía `cad6afe`, el código de la entrega 2, sin
  GL-13. El estado vigente está en la sección 6, punto 4.
- **Forma de entrega:** según lo observado por Pablo, el Typeform permite
  elegir «Entrega final» y pide el enlace de la rama. Pablo decidió que la
  entrega se realiza entre el 08/12/2026 y el 09/12/2026 (sección 6,
  punto 5).

## 2. Secuencia

| Orden | ID | Objetivo | Estado | Depende de | Decisiones que lo bloquean |
|---|---|---|---|---|---|
| 1 | [GL-13](tickets/GL-13-direccion-visual.md) | Dirección visual transversal: paleta, tipografía, navegación, componentes y mapa de pantallas | **implementado, verificado y archivado; archivo con commit en `68f74cc`** (cambio archivado en [`2026-11-16-gl-13-direccion-visual`](../openspec/changes/archive/2026-11-16-gl-13-direccion-visual/); borrador en M254; las mejoras funcionales del listado pasaron a GL-14 en M257); decisiones P-34 a P-40 **resueltas** (M257, M261 y M264); implementación autorizada en M264 e implementado en M264 a M266, con `bin/ci` en código 0 en M270; conformidad visual de Pablo (tarea 3.3, M272); publicado en el PR #8 (M278 y M281) y mergeado en `feature/entrega-2-pp` con `e6fce0b`, merge **revertido** en esa rama con `3dc4e90`; PR #9 cerrado sin merge, con CI en verde sobre `68f74cc` | GL-05, GL-06, GL-07, GL-11 | — |
| 2 | [GL-15](tickets/GL-15-formulario-feedback.md) | Formulario completo «+ Feedback» en la ficha (T2.1 del Anexo G; criterios 2.1, 2.2 y 2.7, más 2.3 a 2.5 y 2.10 aplicados al formulario) | **implementado, verificado, integrado en esta rama y archivado** (cambio archivado en [`2026-11-19-gl-15-formulario-feedback`](../openspec/changes/archive/2026-11-19-gl-15-formulario-feedback/); borrador del 17/11/2026, implementación autorizada e implementada el 18/11/2026); decisiones de diseño cerradas; verificación local (`bin/ci` en código 0 con la base de avisos actualizada) y conformidad visual de Pablo registradas; publicado en `cebc659` con el CI remoto en verde; archivado el 19/11/2026, con el delta de GL-14 ajustado (tarea 4.4) | T1.6 (GL-06), cumplida; GL-13 para los tokens y componentes | — |
| 3 | [GL-16](tickets/GL-16-ruby-4-0-10.md) | Ruby 4.0.10, la versión que pide Brakeman 8.1.1 por CVE-2026-132825 | **publicado y archivado** el 21/11/2026: commit `d2c6db4`, CI [44938564609](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/44938564609) en verde (M398 y M401) | — | — |
| 4 | [GL-14](tickets/GL-14-mejoras-listado-personas.md) | Mejoras funcionales del listado «Personas» | **publicado y archivado** el 21/11/2026: commit `ca2d5da`, CI [44938564609](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/44938564609) en verde (M395 y M401); decisiones P-41 a P-53 aprobadas (M257 y M258) | GL-05, GL-06, GL-07; GL-13 para los tokens y componentes; GL-16 para publicar (`bin/ci`) | — |
| 5 | [GL-17](tickets/GL-17-presentacion-listado-personas.md) | Presentación del listado «Personas»: total y aviso en dos líneas, y «Registrar la primera» como acción secundaria (alternativa B de M405) | **publicado y archivado**: commit `1c2f513`, CI [45026017961](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/45026017961) en verde (M424) y archivo el 22/11/2026 en [`2026-11-22-gl-17-presentacion-listado-personas`](../openspec/changes/archive/2026-11-22-gl-17-presentacion-listado-personas/) (M425); borrador en M408, P-54 y P-55 aprobadas (M415), implementado en M417 con `bin/ci` en código 0 y conformidad visual de Pablo (M420) | GL-14 y GL-13, archivados | — |
| 6 | [GL-04](tickets/GL-04-administracion-personas-asignaciones.md) | Administración de personas y asignaciones (T1.3 del Anexo G): crear y editar personas, asignar líderes y terminar asignaciones, solo con el rol administrativo. Antes, invitaciones y alta de cuentas (T1.2 del Anexo G): invitar líderes y administradoras, aceptar con contraseña propia y administrar las cuentas invitadas | **T1.2 publicada y archivada** (cambio `gl-04-invitaciones-cuentas`; borrador en M431, decisiones en M432 a M436, implementación en M442, `bin/ci` en código 0 desde M443, conformidad visual en M445, publicada en `5ff4380` con el CI en verde en M452 y archivada en M454). **T1.3 implementada y verificada en local** (cambio `gl-04-administracion-personas-asignaciones`; borrador en M429, decisiones en M440 y M441; aprobación para implementar, `bin/ci` en código 0 y conformidad visual el 01/12/2026). **T1.3 publicada y archivada** el 02/12/2026: commit `32a48fe40522d9eedb498ee6c44a271580c1dc38`, CI [46890045293](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46890045293) en verde, y archivo en `4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3` ([`2026-12-02-gl-04-administracion-personas-asignaciones`](../openspec/changes/archive/2026-12-02-gl-04-administracion-personas-asignaciones/)), CI [46939878402](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46939878402) en verde; publicados en esta rama. **Despliegue:** según el estado informado por Pablo, figura en el código desplegado en Render (desde `a721699`; último deploy confirmado: `66247bc`); no se validó directamente desde Render | GL-02, GL-03, GL-05 y GL-13, archivados; T1.2 antes que T1.3 (P-73); para desplegar T1.2 en producción, ADR-8 resuelta y el correo verificado (P-71), y los logs del proxy de Render revisados (P-70): cubierto en GL-22, con la alternativa de M728 para P-70 | P-56 a P-63 (decididas en M440 y M441); P-64 a P-73 (aprobadas, M432 y M433) |
| 7 | [GL-18](tickets/GL-18-baja-reactivacion-personas.md) | Baja y reactivación de personas desde la ficha de administración (T7.1 del Anexo G; criterios 1.6, 1.7 y 1.14) | **publicado y archivado** (cambio archivado en [`2026-12-06-gl-18-baja-reactivacion-personas`](../openspec/changes/archive/2026-12-06-gl-18-baja-reactivacion-personas/)): P-74 a P-78 resueltas por Pablo (tarea 0.3); implementado en M608 con `bin/ci` en código 0, con 662 ejemplos y 0 fallas; conformidad visual de Pablo (tarea 3.2, M610), con observaciones menores no bloqueantes; publicado en `935b5e945d8d715568855235f42505f6f6775474` con el CI [47661073034](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47661073034) en verde (4.1) y archivado en M619 (4.2); cierre publicado en `2434dccc7266573f249c6af30d1934f13c08e834`, con el CI [47663926737](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47663926737) en verde en el intento 2 (el intento 1 falló solo en `test`, por una falla intermitente de Selenium en una prueba de sistema de T1.3) | T1.3 de GL-04, archivada (en el Anexo G, T7.1 depende solo de T1.3). GL-03 y GL-05, archivados, son antecedentes: aportan el alcance de personas y el estado activo que GL-18 reutiliza. No requiere ADR-8 ni despliegue | — (P-74 a P-78 resueltas) |
| 8 | [GL-19](tickets/GL-19-compartir-revocar-entradas.md) | Compartir y revocar una entrada lista: primer incremento de I4 (T4.1, T4.3, T4.4, T4.6 y el efecto de T4.5 sobre las comparticiones; criterios 3.9, 4.8 a 4.10, 5.6, 5.7, 5.9, 5.10 y 5.12, y las ramas de compartidas de 1.9, 1.15, 4.2, 4.3, 4.12 y 4.13) | **publicado y archivado** (cambio archivado en [`2026-12-06-gl-19-compartir-revocar-entradas`](../openspec/changes/archive/2026-12-06-gl-19-compartir-revocar-entradas/)): P-79 a P-87 resueltas por Pablo (tarea 0.3); `bin/ci` local en verde (699 ejemplos, 0 fallos) y conformidad visual de Pablo (tarea 3.2); publicado en `46e0ff4c33efd6af0fd95f0d6edcc5f61237a9e0` con el CI [47676809546](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47676809546) en `success` al primer intento (tarea 4.1) y archivado en M650 (tarea 4.2); cierre publicado en `88aecf7e9af778aaed84ae0084b5bf826ef0a82c`, con el CI [47679090270](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47679090270) en verde en el intento 2 (el intento 1 falló solo en `test`, por la falla intermitente de Selenium en una prueba de sistema de T1.3, que no se modificó); seguimiento publicado en `bf109b09deb93e4a36342f101266f9c93e63166e`, con el CI [47706478202](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47706478202) en verde al primer intento Fuera de alcance: el feed y los filtros (I6), la vista del autor sin asignación (I5), la revocación administrativa (I8) y los nombres de otros líderes en la ficha (T4.2) | GL-04 T1.3 (asignaciones con terminar y reasignar), GL-06, GL-07 y GL-15 (entradas, detalle, resumen y cronología) y GL-18 (persona inactiva con asignaciones conservadas), archivados. P-79 resolvió la propuesta adicional de ADR-4 que el Anexo G marcaba como bloqueante de I4 | — (P-79 a P-87 resueltas) |
| 9 | [GL-21](tickets/GL-21-encabezado-inicio-sesion.md) | Encabezado y jerarquía de la página de inicio de sesión: el nombre «Growth Log», el texto «Feedback privado para líderes.» y el título, en un bloque de 24 rem, dentro de P-40 y sin funcionalidad nueva | **publicado y archivado** (cambio archivado en [`2026-12-07-gl-21-encabezado-inicio-sesion`](../openspec/changes/archive/2026-12-07-gl-21-encabezado-inicio-sesion/); pedido en M688 y orden del encabezado corregido en M689): `bin/ci` en código 0 con 704 ejemplos y 0 fallos (tarea 3.1); conformidad visual de Pablo, con observaciones menores no bloqueantes (tarea 3.2, M692); commit `0b6f1c59099433472b89b6884d5c2f5093988d54`, cuyo CI [47826075894](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47826075894) pasó `test`, `lint` y `scan_js` y falló solo en `scan_ruby` por dos avisos nuevos de `websocket-driver` 0.9.1; el commit `9b3515b10af5af5b4cda00588bb596a64332c51d` incluye GL-21 y la actualización a 0.9.2, con el CI [47832866858](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47832866858) en `success` (tarea 4.1); archivado en M710 (tarea 4.2) | GL-11 (spec `sign-in-presentation`) y GL-13 (P-40), archivados | — (decisiones de Pablo del 07/12/2026: dentro de P-40; el nombre como texto, sin marca; sin promesas de registro, invitaciones ni Google) |
| 10 | [GL-22](tickets/GL-22-correo-produccion.md) | Correo de invitaciones en producción: envío por la API de Gmail con OAuth 2.0 y solo `gmail.send`, enlaces por HTTPS con el host que asigna Render y estado de la configuración sin mostrar valores, sin habilitar el envío; prepara T9.2 del Anexo G (entrega real de invitaciones) | **envío habilitado y desplegado en producción (`d7a0590` y `a721699`); invitación y aceptación comprobadas en producción solo con `wpify.app`; 3.2 y 3.3 cerradas por decisión de Pablo con alcance reducido (M771); `lidr.co` sin probar, en seguimiento; archivado (M772)** (cambio [`gl-22-correo-produccion`](../openspec/changes/archive/2026-12-08-gl-22-correo-produccion/proposal.md)): pedido en M717 con SMTP de Google Workspace y reemplazado en M719 por la API de Gmail con OAuth, porque la cuenta no ofrece contraseñas de aplicación; 20 ejemplos de GL-22 en verde, `bin/rails zeitwerk:check` en verde y `bin/bundler-audit update` en código 0; `bin/ci`, primera corrida en código 1 (724 ejemplos, 1 fallo intermitente en `spec/system/people_listing_spec.rb`, ajeno a GL-22) y segunda corrida en código 0 (724 ejemplos, 0 fallos) (tareas 1.5 y 3.1, M720 y M721). Adaptado después para que el código de invitación no viaje en la URL: enlace genérico y código manual enviado por POST como `invitation_code`, filtrado de los logs de Rails; `bin/ci` en código 0 con 734 ejemplos y 0 fallos (tarea 3.7). Pablo aceptó ese flujo, solo para GL-22, como alternativa a la revisión de los logs del proxy de P-70 (M728, tareas 3.4 y 3.8); los logs de Render no se inspeccionaron. En Render, según Pablo (M725), las variables OAuth, el remitente y los dominios de P-67 se guardaron con «Save only». **Estado al 08/12/2026:** commit `d1206a4` publicado (M738 y M739), con el CI remoto en verde ([47979546532](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47979546532), 734 ejemplos, 0 fallos; M740 y M741). Según Pablo, Render informa el servicio Production como Live en `d1206a4`, y las variables OAuth nuevas se guardaron antes de ese deploy. Ese commit tiene `delivery_ready` en `false`: el envío sigue deshabilitado en el servicio. El commit Live no es lo mismo que la rama vinculada (linked branch) del servicio, que no se registra aquí porque no se confirmó en el panel. Las tareas de correo no se ejecutaron desde el servicio: el plan de Render no ofrece Shell. **En local**, según Pablo, con los valores ingresados sin eco y el hostname cargado a mano solo para esa prueba (M744): `growth_log:correo:estado` en código 0, con todas las variables presentes y ninguna faltante, y `growth_log:correo:oauth` en código 0, con solo el permiso `gmail.send`; el asistente no vio esas salidas. **Activación preparada solo en el árbol local** (M745): `delivery_ready` en `true` en `config/environments/production.rb`, con `bin/ci` en código 0 (734 ejemplos, 0 fallos) y `openspec validate --all --strict` en 25 de 25. **Publicada en `d7a0590`**, con el CI remoto en verde ([48061677273](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48061677273), 734 ejemplos, 0 fallos; tarea 4.1). **Arreglo del origen nulo en `a721699`:** el primer intento de aceptar la invitación en producción respondió 422 por `Origin: null`, causado por `Referrer-Policy: no-referrer`, que pasó a `same-origin` sin cambiar CSRF; el CI remoto quedó en verde ([48105451193](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48105451193), 741 ejemplos, 0 fallos). **Deploy, según Pablo (08/12/2026):** el primer deploy de `a721699` falló en `bin/render-build.sh`, porque la tarea demo encontró dos cuentas fuera del conjunto demo y se negó sin crear ni modificar registros. Pablo quitó `GROWTH_LOG_DEMO_INSTANCE` de Render y el deploy siguiente terminó con éxito (tarea 4.2). **Prueba en producción, según Pablo:** la persona invitada ingresó el código, eligió contraseña, activó la cuenta e inició sesión en Personas, que mostró que todavía no tenía personas asignadas. La invitación quedó consumida (tarea 3.5). Eso confirma el envío y la aceptación en producción, pero no la ejecución de las tareas de correo desde Render, que no tiene Shell. **Cierre sin Shell (M771):** Pablo dio por satisfechas 3.2 y 3.3 con esa evidencia y la configuración `wpify.app,lidr.co` informada como guardada en Render. No se afirma que ambos dominios ni esos comandos se probaron en producción. **Seguimiento: `lidr.co` no se probó**; queda fuera de la prueba controlada, para que lo prueben los usuarios más adelante. **Archivo (4.3):** el primer intento se revirtió porque tres requisitos MODIFIED del delta superaban los 500 caracteres. En M772 se acortaron, con el detalle pasado a escenarios sin cambiar su significado, y el cambio se archivó en `openspec/changes/archive/2026-12-08-gl-22-correo-produccion/`, con `openspec validate --all --strict` en 24 de 24 | T1.2 de GL-04, publicada y archivada. En el Anexo G, T9.2 depende de T1.2 y de T9.1 (despliegue solo con el CI en verde) | ADR-8: proveedor elegido por Pablo para GL-22 (API de Gmail con OAuth, M719); el Anexo D, de referencia histórica, lo registra abierto. Para habilitar el envío (P-71). **Configurado en Render** (M725; las OAuth nuevas, guardadas antes del deploy de `d1206a4`, según Pablo): credenciales OAuth, remitente y dominios de P-67, `wpify.app` y `lidr.co` (M719). **Validado solo en local** (M744): `growth_log:correo:estado` y `growth_log:correo:oauth` en código 0; no desde el servicio, que no tiene Shell (tareas 3.2 y 3.3, abiertas). **Hecho:** activación publicada y desplegada (4.1 y 4.2), y envío controlado con aceptación en producción, según Pablo (3.5). **Cerradas por decisión de Pablo (M771), con alcance reducido:** 3.2 y 3.3. Las tareas de correo solo se ejecutaron en local, y en producción solo se probó `wpify.app`. **Seguimiento:** probar `lidr.co`, a cargo de los usuarios. **Archivado** (4.3, M772). Logs del proxy de Render (P-70, 3.4): reemplazados solo para GL-22 por el código manual por POST (M728), sin inspeccionarlos; que el proxy no registre el cuerpo es una inferencia, no una comprobación. La administración de Workspace solo intervendría si la validación muestra un bloqueo de los controles de API; hoy no hay ninguno observado |
| 11 | [GL-23](tickets/GL-23-otros-lideres-ficha.md) | Nombres de los otros líderes en la ficha (T4.2 del Anexo G; criterio 1.18, PT-12) | **publicado, archivado y desplegado en `66247bc`, según Pablo** (cambio archivado en [`2026-12-08-gl-23-otros-lideres-ficha`](../openspec/changes/archive/2026-12-08-gl-23-otros-lideres-ficha/)): pedido por Pablo el 08/12/2026, con implementación en el mismo paso, como GL-21; `bin/ci` en código 0 con 746 ejemplos y 0 fallos; P-88 a P-91 aprobadas y conformidad visual sobre la captura real de la ficha (M781); publicado en `6898279` con el CI [48161293091](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48161293091) en verde, según Pablo (4.1); no se iba a desplegar para esta entrega por decisión de Pablo, porque no es requisito para presentarla (4.2, M790), y archivado (4.3, M790); después se desplegó en `66247bc`, y 4.2 sigue abierta porque falta la comprobación en Render | T1.4; GL-19 (P-85, que GL-23 reemplaza en su primera parte) | P-88 a P-91 (aprobadas, M781) |
| 12 | [GL-24](tickets/GL-24-autor-sin-asignacion.md) | Autor sin asignación: sección en «Personas» con las entradas propias sobre personas que ya no acompaña, con datos mínimos y enlace solo al detalle (I5, T5.1 del Anexo G; criterios 1.9, 3.10, 4.14 y 5.12; PT-11) | **publicado, archivado y desplegado en `66247bc`, según Pablo** (cambio archivado en [`2026-12-08-gl-24-autor-sin-asignacion`](../openspec/changes/archive/2026-12-08-gl-24-autor-sin-asignacion/)): pedido por Pablo el 08/12/2026 (M797), con implementación en el mismo paso; P-92 a P-94 decididas por Pablo; `bin/ci` en código 0 con 753 ejemplos y 0 fallos; conformidad visual de Pablo sobre la captura real de la sección (M799); publicado en `355ed01` con el CI [48183648148](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48183648148) en verde, según Pablo (4.1); no se iba a desplegar para esta entrega por decisión de Pablo (4.2, M806), y archivado (4.3, M806); después se desplegó en `66247bc`, y 4.2 sigue abierta porque falta la comprobación en Render | T4.5; GL-19 (detalle y revocación sin asignación, P-81, P-86) | P-92 a P-94 (decididas) |
| 13 | [GL-25](tickets/GL-25-feed-y-filtros.md) | Feed «Feedback» con alcance, orden y paginación, y filtros sin recargar en el feed y en la ficha (I6, T6.1 y T6.2 del Anexo G; criterios 4.6, 4.7, 4.11, 5.1 a 5.5, 5.7, 5.8 y 5.10; PT-3 y PT-4 en el feed) | **publicado, archivado y desplegado en `66247bc`, según Pablo** (cambio archivado en [`2026-12-08-gl-25-feed-y-filtros`](../openspec/changes/archive/2026-12-08-gl-25-feed-y-filtros/)): pedido por Pablo el 08/12/2026 (M817), con implementación en el mismo paso; P-95 a P-97 decididas por Pablo; `bin/ci` en código 0 con 773 ejemplos y 0 fallos; conformidad visual de Pablo a 1280 px (M819), sin revisión en móvil; publicado en `5adb46f` con el CI [48213696649](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48213696649) en verde, según Pablo (4.1); no se iba a desplegar para esta entrega por decisión de Pablo, que podía reconsiderarse después (4.2, M823), y archivado (4.3, M823); después se desplegó en `66247bc`, y 4.2 sigue abierta porque falta la comprobación en Render | T3.1 y T5.1 (GL-07 y GL-24); alcance de entradas de GL-19 | P-95 a P-97 (decididas) |
| 14 | [GL-26](tickets/GL-26-ciclo-de-vida-cuentas.md) | Ciclo de vida de cuentas: desactivar cuentas e invalidar sus sesiones, proteger a la última administradora y cuenta con las dos funciones (I7, T7.2 a T7.4 del Anexo G; criterios 1.11, 1.12, 1.21 y 5.11; PT-5, PT-6 y PT-9) | **publicado, archivado y desplegado en `66247bc`, según Pablo** (cambio archivado en [`2026-12-09-gl-26-ciclo-de-vida-cuentas`](../openspec/changes/archive/2026-12-09-gl-26-ciclo-de-vida-cuentas/)): pedido por Pablo el 09/12/2026 (M828), con implementación en el mismo paso; P-98 a P-101 decididas por Pablo, incluida la decisión bloqueante del Anexo G sobre el rol; `bin/ci` en código 0 con 793 ejemplos y 0 fallos; conformidad visual de Pablo a 1280 px (M829), sin revisión en móvil; publicado en `71f9876` con el CI [48280727127](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48280727127) en verde, según Pablo (4.1); no se iba a desplegar en esta entrega por decisión de Pablo (4.2, M834), y archivado (4.3, M834); después se desplegó en `66247bc`, y 4.2 sigue abierta porque falta la comprobación en Render | T7.2: E2 y T4.6; T7.3: T7.2; T7.4: T7.2 y T6.1 (GL-25). T7.1 es GL-18 | P-98 a P-101 (decididas) |
| 15 | [GL-28](tickets/GL-28-revocacion-administrativa.md) | Revocación administrativa: la administración consulta las comparticiones vigentes con metadatos mínimos y revoca una con motivo obligatorio, sin leer la entrada (I8, T8.1 del Anexo G; criterio 1.13; PT-1 y PT-10) | **publicado, archivado y desplegado en `66247bc`, según Pablo** (cambio archivado en [`2026-12-09-gl-28-revocacion-administrativa`](../openspec/changes/archive/2026-12-09-gl-28-revocacion-administrativa/)): pedido por Pablo el 09/12/2026 (M849), con implementación en el mismo paso, a partir del análisis previo (M847); P-102 a P-109 aprobadas por Pablo, incluida la decisión bloqueante del Anexo G sobre los metadatos; `bin/ci` en código 0 con 818 ejemplos y 0 fallos; conformidad visual de Pablo a 1280 y 375 px y del motivo vacío a 375 px (M850); publicado en `a6cb857` con el CI [48298996951](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48298996951) en verde, según Pablo (4.1); despliegue diferido al despliegue final conjunto, por decisión de Pablo (4.2, M854), hecho en `66247bc`, y archivado (4.3, M854) | T4.4 (GL-19) y T6.1 (GL-25) | P-102 a P-109 (decididas) |
| 16 | [GL-29](tickets/GL-29-respaldo-y-errores.md) | Restauración probada y errores sin feedback: la restauración offline de una copia manual cifrada de la base de Render en un PostgreSQL 18.7 descartable, y los errores de base de datos registrados sin el mensaje ni la causa original (I9, T9.3 y T9.4 del Anexo G; RN-5, ADR-8) | **publicado, archivado y desplegado en `66247bc`, según Pablo** (cambio archivado en [`2026-12-09-gl-29-respaldo-y-errores`](../openspec/changes/archive/2026-12-09-gl-29-respaldo-y-errores/)): pedido por Pablo el 09/12/2026 (M860), a partir del análisis de I9 (M855) y del plan aprobado (M859 y M860); P-110 a P-113 aprobadas por Pablo. T9.3, cumplida con alcance acotado según la verificación informada por Pablo: inventario del dump comparado con la base restaurada, sin comparar cada valor con producción; `bin/ci` en código 0 con 821 ejemplos y 0 fallos; publicado en `4ecc443` con el CI [48369969807](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369969807) en verde, según Pablo (4.1, M865); despliegue diferido al despliegue final conjunto, por decisión de Pablo (4.2, M866), hecho en `66247bc`, y archivado (4.3, M866) | T9.1 (sigue abierta) | P-110 a P-113 (aprobadas) |
| 17 | [GL-30](tickets/GL-30-dominios-invitacion.md) | Dominios de invitación explícitos: se permite cualquier dominio nombrado en `GROWTH_LOG_INVITATION_DOMAINS`, incluidos proveedores públicos como `gmail.com` (P-114, que ajusta P-67); el requisito pasa a «Dominios permitidos»; sin cambios de código | **publicado, archivado y desplegado en `66247bc`, según Pablo** (cambio archivado en [`2026-12-09-gl-30-dominios-invitacion`](../openspec/changes/archive/2026-12-09-gl-30-dominios-invitacion/)): pedido por Pablo el 09/12/2026 (M875) y aprobado con P-114 (M876); `bin/ci` en código 0 con 827 ejemplos y 0 fallos; valor previsto para producción, `wpify.app,lidr.co,auntap.com,gmail.com`, **pendiente de que Pablo lo aplique en Render**, conservando `wpify.app` y `lidr.co`; publicado en `6ceefd7` con el CI [48388980124](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48388980124) en verde, según Pablo (4.1); despliegue diferido al despliegue final conjunto (4.2, M879), hecho en `66247bc`; la variable de producción no se verificó, y archivado (4.3, M879) | T1.2 de GL-04 y GL-22 | P-114 (aprobada) |
| 18 | [GL-31](tickets/GL-31-addressable-2-10-0.md) | `addressable` 2.10.0 por 14 avisos de seguridad contra 2.9.2, que hicieron fallar `scan_ruby` en los CI de `0e6667c` y `ac17049`; solo `Gemfile.lock`, sin cambios de producto | **publicado y archivado** (cambio archivado en [`2026-12-09-gl-31-addressable-2-10-0`](../openspec/changes/archive/2026-12-09-gl-31-addressable-2-10-0/)): pedido por Pablo el 10/12/2026 (M913); `bin/bundler-audit` sin vulnerabilidades y `bin/ci` en código 0 con 827 ejemplos y 0 fallos; publicado en `c63903d` (M914), con el CI [48441144115](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48441144115) en verde (M916), y archivado (M918); sin deploy, porque la gema está solo en el grupo `:test` | — | — |
| — | GL-11, tarea 3.3 | Comprobación manual de Pablo y archivo | **cerrado: comprobado, archivado y publicado**; cierre publicado en `259e6bd7086f4718b440768cda00a65661c98f9d` con el CI [47123307431](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47123307431) en verde (M572): comprobación manual de Pablo conforme (tarea 3.3, M558); 4.1 supersedida, no ejecutada según el criterio original, y 4.2 no aplicable (M560); archivo el 03/12/2026 en [`2026-12-03-gl-11-presentacion-inicio-sesion`](../openspec/changes/archive/2026-12-03-gl-11-presentacion-inicio-sesion/), con la spec nueva `sign-in-presentation` (M561). Antes: pendiente (M245); entorno local preparado para la comprobación de Pablo, y la tarea 3.3 y CA7 aclarados respecto del diseño vigente (M540) | GL-13, GL-15, GL-14, GL-17 y GL-04, si se implementan. **Cumplidas para la comprobación local (M540):** GL-13, GL-15, GL-14 y GL-17, archivados; GL-04 cumple porque T1.2 y T1.3 están implementadas, publicadas y archivadas en esta rama. En ese momento T1.2 no estaba desplegada por ADR-8 (P-71); según el estado informado por Pablo, figura en el código desplegado en Render (desde `a721699`; último deploy confirmado: `66247bc`), sin validación directa desde Render | — |

**Para presentar la entrega (entre el 08/12/2026 y el 09/12/2026):**

1. Comprobar en la demo de Render, con `66247bc`, el recorrido que se va a
   mostrar. Según Pablo, el 09/12/2026 inició sesión desde Brave con las
   dos cuentas de líder y la administradora; no se verificó el contenido
   completo de la base (sección 6, punto 4).
2. Completar el Typeform con el enlace de la rama
   `feature/entrega-final-pp` (sección 6, punto 5).

`lidr.co` no bloquea esta entrega. No se probó en la invitación
controlada de GL-22 y queda como seguimiento para que lo prueben los
usuarios.

**MVP diferido (Anexo G), estado vigente.** GL-04 (T1.2 y T1.3) y GL-22
ya no son diferidos.

- **I4:** GL-19 cubrió el primer incremento (T4.1, T4.3, T4.4, T4.6 y el
  efecto de T4.5 sobre las comparticiones). T4.2, los nombres de los otros
  líderes en la ficha, quedó publicada y archivada en GL-23, y desplegada en
  `66247bc`. La rama del feed se completa con I6.
- **I5:** T5.1, la vista mínima del autor sin asignación y la revocación
  sin asignación, quedó publicada y archivada en GL-24, y desplegada
  en `66247bc`.
- **I6:** T6.1, el feed con alcance, orden y paginación, y T6.2, los
  filtros sin recargar en el feed y en la ficha, quedaron publicados y
  archivados en GL-25, y desplegados en `66247bc`. Con I6, la
  rama del feed de I4 queda cubierta.
- **I7:** GL-18 cubrió T7.1 (baja y reactivación de personas). T7.2, la
  desactivación de cuentas con invalidación de sus sesiones; T7.3, la
  protección del último administrador, y T7.4, la cuenta con las dos
  funciones, quedaron publicadas y archivadas en GL-26, y desplegadas en
  `66247bc`.
- **I8:** T8.1, la consulta y la revocación administrativa de las
  comparticiones, quedó publicada y archivada en GL-28, y desplegada en
  `66247bc`.
- **I9:** GL-22 cubrió T9.2, la entrega real de invitaciones. GL-29
  cubre T9.3, cumplida con alcance acotado (una restauración offline de
  una copia manual en una base descartable; los respaldos periódicos, la
  retención y el vencimiento de la base gratuita quedan fuera), y T9.4,
  los errores de base de datos sin contenido de feedback en los logs;
  publicado en `4ecc443`, archivado y desplegado en `66247bc`. I9 sigue
  diferido: T9.1 sigue pendiente, porque los despliegues de esta entrega
  se hicieron después de un CI en verde, pero no se probó que un CI en
  rojo impida desplegar; los respaldos periódicos, su retención y el
  vencimiento de la base gratuita siguen diferidos.

El orden de lo diferido lo decide Pablo. Cada tarea recibe su ID cuando
se planifique, sin reutilizar números.
GL-13 no los adelanta. Solo prevé su presentación en el mapa de pantallas
de su diseño. El formulario «+ Feedback» (T2.1, diferido en la entrega 2
por P-11) recibió el ID GL-15 el 17/11/2026.

**Por qué este orden.** GL-13 define los tokens y los componentes que usa
el listado de GL-14. Así el listado se construye una sola vez con su forma
final. GL-14 no depende de GL-13 en su comportamiento. GL-15 va antes
que GL-14 porque completa criterios ya definidos de H2, depende solo de
T1.6, ya cumplida, y GL-14 todavía no tenía autorización para implementar. El
orden entre los dos no cambia el alcance de ninguno. GL-16 va antes de
publicar GL-14, porque sin Ruby 4.0.10 `bin/ci` falla en Brakeman y no hay
verificación válida para ningún cambio. La comprobación manual de GL-11
va al final, cuando la interfaz sea definitiva (M245).

**ID elegidos:** GL-13 era el siguiente libre, después de GL-12 del plan
de la entrega 2. GL-14 es el siguiente después de GL-13 (M257): no hay
otro GL-14 en el repositorio, los cambios de OpenSpec ni las ramas. GL-16
es el siguiente después de GL-15 (M399): no aparece en el repositorio, y
GL-04 sigue reservado para lo diferido. GL-17 es el siguiente después de
GL-16 (M408): no hay otro GL-17 en el repositorio, los cambios de
OpenSpec ni las ramas. GL-04 no es un ID nuevo: es el reservado desde la
entrega 2 para la administración, y en M429 recibió su ticket y su cambio
de OpenSpec, limitados a T1.3. En M431, T1.2 recibió su propio cambio
de OpenSpec dentro del mismo ID (`gl-04-invitaciones-cuentas`). GL-18 es
el siguiente después de GL-17: no hay otro GL-18 en el repositorio, los
cambios de OpenSpec ni las ramas. GL-19 es el siguiente después de GL-18:
tampoco aparece en el repositorio, los cambios de OpenSpec ni las ramas.
GL-23 es el siguiente libre después de GL-22: no aparece en el
repositorio, los cambios de OpenSpec, las ramas ni el historial. GL-24 es
el siguiente después de GL-23, con la misma comprobación; GL-25, el
siguiente después de GL-24, y GL-26, el siguiente después de GL-25.
GL-28 es el siguiente libre después de GL-27, que se usó para el
mantenimiento de una prueba de sistema de invitaciones, con su propio
ticket y fuera de esta secuencia, como GL-20. GL-29 es el siguiente libre
después de GL-28: no aparece en el repositorio, los cambios de OpenSpec,
las ramas ni el historial (M860). GL-30 es el siguiente libre después de
GL-29, con la misma comprobación (M876).
GL-21 es el siguiente libre después de GL-20, que se usó para el
mantenimiento de una prueba de sistema de T1.3, con su propio ticket: no
aparece en el repositorio, los cambios de OpenSpec, las ramas ni el
historial. GL-22 es el siguiente libre después de GL-21: fuera de sus
propios archivos, no aparece en el repositorio, los cambios de OpenSpec,
las ramas ni el historial.

## 3. GL-13. Dirección visual (implementado y archivado)

Implementado, verificado y archivado; el archivo tiene commit en
`68f74cc` (sección 1.1). Lo que sigue describe su alcance.

- **Problema:** la paleta es genérica y cada pantalla se resolvió por
  separado. Un borrador solo se distingue de una entrada lista por su
  texto, y no hay una forma prevista para compartir, el feed ni la
  administración.
- **Referencia:** imagen candidata aportada por Pablo (M254), con
  navegación superior y tonos crema, terracota, marrón y verde salvia. Es
  una referencia para explorar, no una especificación ni una decisión. El
  listado tiene su propia referencia, `~/Descargas/Lista de
  personas@1x.png` (M256, confirmada en M257).
- **Resultado propuesto:**
  - capability nueva `visual-language`;
  - tokens y componentes;
  - navegación;
  - un mapa de las siete pantallas pedidas, con su respaldo y sus estados.

  La implementación queda limitada a las pantallas con sesión que ya
  existen y no cambia su comportamiento, salvo el aviso de privacidad de
  la ficha (P-38, delta `ADDED` de `people-browsing`). El inicio de sesión
  solo hereda el borde de campos, el foco y el botón común (P-40,
  precisada en M264 y M266).
- **Decidido por Pablo en M261:** P-34, P-35 y P-38 a P-40 (sección 5.1).
- **La referencia contradice decisiones vigentes:**
  - la dimensión «Claridad» frente a P-1;
  - el resumen sin Neutrales ni Total frente a P-2;
  - el orden «Más recientes primero» en la ficha frente a P-10;
  - «Compartida con Ada» frente a D4;
  - la pestaña «Compartir» frente a H5.

  El diseño las corrige. **En M257 Pablo confirmó** que P-10 se mantiene
  y que no se agrega la pestaña «Compartir» (P-36 y P-37).
- **Fuera:** funciones, destinos, roles o puntajes nuevos; las mejoras
  funcionales del listado (GL-14); compartir, el feed, los filtros y la
  administración; mocks en imagen; Render.

## 4. GL-14. Mejoras del listado «Personas» (publicado y archivado)

- **Origen:** propuestas en GL-13 (M255 y M256) y separadas en M257 a
  pedido de Pablo.
- **Ya aprobado y sin cambios:** solo las personas activas asignadas,
  **por nombre como orden predeterminado** (1.14), con conteos que solo
  incluyen lo visible (1.15) y un mensaje si no hay personas (1.16).
- **Aprobado por Pablo en M257:**
  - fila de enlace completo, con foco visible y sin anidar;
  - nombre arriba y «rol · equipo» debajo;
  - conteos neutrales (P-41);
  - «Último hecho» (P-42);
  - búsqueda y filtro (P-43);
  - «Hechos más recientes» como opción (P-44);
  - «Registrar la primera» (P-45);
  - vacío frente a persona sin entradas;
  - sin resultados, «Limpiar filtros» y 375 px.
- **Aprobado por Pablo en M258:** P-46 a P-53 (sección 5.3). Además,
  «Registrar la primera» y los conteos se deciden solo con las entradas
  visibles para la cuenta y sus borradores propios, sin consultas
  globales.
- **Specs:**
  - `people-browsing`: textos y comportamiento del listado;
  - `feedback-capture`: el acceso directo a la captura;
  - `authorization`: el alcance de las lecturas agregadas, sin definir los
    textos de los conteos ni cambiar el modelo de permisos.

  Todo como deltas, sin editar la propuesta original.
- **Revisado:** Pablo dio su conformidad al borrador el 21/11/2026
  (tarea 0.4).
- **Implementación:** autorizada en M395 y hecha el 21/11/2026; grupos
  1 a 3 completos, con `bin/ci` en código 0 sobre Ruby 4.0.10 y Brakeman
  8.1.1 (GL-16).
- **Cierre:** publicado en `ca2d5da` con el CI remoto en verde y
  archivado el 21/11/2026 (M401).
- **Fuera:** la presentación (GL-13), la ficha, I4, I6, GL-04 y Render.

## 5. Decisiones de la entrega final

La numeración continúa la del plan de la entrega 2, que terminó en P-33,
para que ningún número se repita. La columna «Estado» indica qué resolvió
Pablo y en qué mensaje.

### 5.1. GL-13

Todas resueltas por Pablo. Resolverlas no autorizaba implementar: la
implementación se autorizó aparte, en M264.

| # | Decisión | Resuelta en |
|---|---|---|
| P-34 | Paleta cálida, con borde de campos `#857870` y «A mejorar» en ámbar; el contraste se verifica al implementar. Azul para enlaces y etiquetas de contenido compartido, como en la referencia; nunca para las señales de feedback | M261 |
| P-35 | Fuente serif con licencia OFL, alojada en la aplicación, para un aspecto igual en todos los equipos; licencia registrada y sin carga desde servicios externos | M261 |
| P-36 | Se mantiene P-10: la cronología de la ficha va de la más antigua a la más reciente. El texto de P-10 y la spec `feedback-summary` no cambian | M257 |
| P-37 | Sin pestaña «Compartir» en la ficha: compartir ocurre sobre una entrada lista, en su detalle (H5, 5.6, mock 3) | M257 |
| P-38 | La ficha lleva el mismo aviso breve de privacidad que el listado, sin el panel «Quién ve qué». No van el menú «⋯» ni el menú desplegable de la cuenta; «Cerrar sesión» sigue visible, como exige la spec | M261 |
| P-39 | Las etiquetas de origen quedan para un futuro ticket de compartir; se conservan las vigentes | M261 |
| P-40 | Se mantiene el estilo del botón «Iniciar sesión»: no pasa a botón principal (M261). Precisada en M264: el inicio de sesión hereda solo lo que la spec de GL-11 le exige compartir con la captura rápida (borde de campos, foco y botón común). No suma tarjeta, marca, fondo ni tipografía nuevos. «Guardar borrador» queda como botón común. Precisada en M266: «Iniciar sesión» es un botón común, con su fondo, su borde y su color de texto `#2b2320`; no es un botón principal ni se vuelve terracota. Los campos del login conservan el texto negro y comparten con la captura rápida solo el borde y el foco acordados en M264 | M261, M264 y M266 |

### 5.2. GL-14, aprobadas por Pablo (M257)

Se propusieron en GL-13 (M255) y Pablo las aprobó en M257 para GL-14, con
los textos que figuran acá. Las decisiones 1, 2, 8 y 9 del pedido no
tienen número propio. Eran recomendaciones o estados de GL-13 (R-10, R-11,
L8 y L9) y están en el [ticket de GL-14](tickets/GL-14-mejoras-listado-personas.md).

| # | Decisión aprobada | Cambio respecto de lo propuesto en M255 |
|---|---|---|
| P-41 | Conteos neutrales: «Sin entradas todavía» si no hay entradas en ningún estado; «Sin entradas listas · N borradores» si hay borradores propios y ninguna lista visible; «N entradas listas · M borradores» si hay de las dos. Las listas, limitadas a lo que el líder puede ver; los borradores, solo los propios | absorbe el conteo de borradores, que estaba en P-42 |
| P-42 | «Último hecho»: la fecha del hecho más reciente entre las entradas listas visibles; los borradores no cuentan | rótulo «Último hecho» en lugar de «Última entrada lista» |
| P-43 | Búsqueda por nombre y filtro por equipo, limitados a las personas activas asignadas al líder | el mecanismo lo fija P-51 |
| P-44 | Orden por nombre como predeterminado (1.14) y «Hechos más recientes» como opción, con la misma fecha que P-42; en empates, por nombre y después por ID | nombre «Hechos más recientes» en lugar de «Actividad reciente» |
| P-45 | «Registrar la primera» para una persona sin entradas: acción independiente de la fila, hacia la captura existente, con la misma autorización y vuelta a la ficha al guardar | sin cambios |

### 5.3. GL-14, aprobadas por Pablo (M258)

En M257 quedaron abiertas como consecuencias funcionales que las
decisiones anteriores no definían. Pablo las decidió en M258. Detalle en el
[diseño de GL-14, sección 5](../openspec/changes/archive/2026-11-21-gl-14-mejoras-listado-personas/design.md).

| # | Decisión aprobada |
|---|---|
| P-46 | Con entradas listas y ningún borrador: «N entradas listas» |
| P-47 | En «Hechos más recientes», las personas sin entradas listas visibles para la cuenta van al final; los borradores no participan del orden |
| P-48 | «Limpiar filtros» borra la búsqueda y el filtro por equipo y conserva el orden elegido |
| P-49 | Búsqueda por coincidencia parcial en el nombre, sin distinguir mayúsculas ni acentos |
| P-50 | «Sin equipo indicado» en el filtro si hay personas sin equipo; el modelo permite ese estado |
| P-51 | Búsqueda, filtro por equipo y orden se procesan en el navegador, sobre las personas autorizadas. La selección se pierde al recargar y no se guarda en la URL (precisado en M259) |
| P-52 | La captura abierta desde el listado vuelve a la ficha, como hoy |
| P-53 | Total «N personas que acompañás», que cuenta las personas asignadas y no cambia al filtrar, y aviso breve de privacidad, una sola vez. Sin personas asignadas, el mensaje vacío reemplaza el total y el aviso (confirmado en M259) |

### 5.4. GL-17, aprobadas por Pablo (M415)

Surgen de la auditoría de M407 y de la alternativa B de M405. Se
propusieron en M408 y Pablo las aprobó en M415. Aprobarlas no autoriza
implementar (tarea 0.4). Detalle en el
[diseño de GL-17](../openspec/changes/archive/2026-11-22-gl-17-presentacion-listado-personas/design.md).

| # | Decisión | Estado |
|---|---|---|
| P-54 | El total y el aviso de privacidad de P-53, en líneas apiladas: el total arriba y el aviso debajo, sin el separador «·». Los textos no cambian | aprobada (M415) |
| P-55 | «Registrar la primera» como acción secundaria pequeña, con el borde del botón común de GL-13, distinta de la fila y de la píldora del conteo, y con 44 px de alto. Desde 40 rem, la fecha, el conteo y la acción van a la derecha del nombre y de «rol · equipo»; más angosto, debajo. Los selects siguen apilados a 375 px. Mejora la señal visual, pero no elimina que un toque fuera del botón pueda abrir la ficha | aprobada (M415) |

### 5.5. GL-04, T1.3 (M429; decisiones de Pablo en M440 y M441)

Surgen de D1, PP-8 y los criterios 1.4, 1.5, 1.8 a 1.10, 1.20 y 1.21, y
de la elección de Pablo en M429 de seguir D1 y PP-8 para la vista de
administración. Pablo las decidió en M440, después de la matriz (M437), el
dictamen (M438) y la presentación breve (M439). En M441 eligió R3 para el
reenvío y la corrección del correo en P-58. Detalle en el
[diseño de GL-04](../openspec/changes/archive/2026-12-02-gl-04-administracion-personas-asignaciones/design.md).

| # | Decisión | Estado |
|---|---|---|
| P-56 | Rutas en español bajo `/administracion` (listado, nueva, ficha, editar, asignar y terminar) y enlace «Administración» en la cabecera solo para administradoras activas. Ajuste: en T1.2, que va antes, el enlace lleva a «Cuentas»; T1.3 suma «Personas» y una navegación interna «Personas · Cuentas», y desde entonces el enlace lleva a «Personas» | **aprobada con ajuste** (M440) |
| P-57 | La administración muestra nombre, rol, equipo, estado y líderes activos; en la ficha, las asignaciones activas y terminadas, con nombre y correo del líder, sus fechas y quién las creó. Nunca entradas, resúmenes, conteos, «Último hecho» ni fechas de hechos | **aprobada** (M440) |
| P-58 | El rol de administradora gestiona personas y asignaciones y, por sí solo, no da acceso al feedback; asignada como líder, accede solo por esa asignación. B+C: una administradora no se asigna a sí misma, y cada asignación registra quién la creó (`assignments.assigned_by_id`, la única migración de T1.3). Además, no puede asignar una cuenta quien emitió su invitación original ni quien corrigió su correo; quien solo la reenvió, sí (R3, M441; con la atribución de invitaciones de T1.2). Reduce la vía indirecta hacia la capacidad de líder, pero no evita que alguien use otra cuenta ni que dos personas actúen de común acuerdo | **aprobada** (M440; R3 en M441) |
| P-59 | Las personas inactivas se listan y se editan, y sus asignaciones activas se pueden terminar; las reglas vigentes no cambian. No se les asigna un líder: no se ofrece y el pedido directo responde 422 (A) | **aprobada: A** (M440) |
| P-60 | Terminar fija `ended_at` con `Time.current` mediante una actualización condicionada a `ended_at IS NULL` y conserva la asignación. Terminar una ya terminada no cambia la fecha y vuelve a la ficha sin error (A, como P-25) | **aprobada: A** (M440) |
| P-61 | Una asignación activa repetida no se crea y se informa «<Nombre> ya está asignado a esta persona.»; la garantía es el índice único parcial existente, y el rescate de `ActiveRecord::RecordNotUnique` es obligatorio para no responder 500 | **aprobada** (M440) |
| P-62 | Nombre, rol y equipo sin espacios en los bordes; rol o equipo vacíos se guardan como no indicados; nombre obligatorio con «Indicá el nombre.»; sin catálogo ni límites nuevos | **aprobada** (M440) |
| P-63 | Después de guardar se vuelve a la ficha de administración con «Persona creada.», «Persona actualizada.», «Asignación creada.» o «Asignación terminada.»; con errores, 422: el formulario de persona o la ficha de administración con el error junto al campo | **aprobada** (M440) |

### 5.6. GL-04, T1.2 (M431; decisiones de Pablo en M432 y M433)

Surgen de AM-5, D1, PP-1, PP-8, los criterios 1.1 a 1.3, PT-7, PT-8 y E4,
y de la elección de Pablo en M431 de limitar T1.2 a las cuentas de líderes
y administradoras (la cuenta de la persona acompañada queda en D4). En
M432 Pablo decidió ocho de las diez, y en M433, las dos restantes. En M434
precisó la revocación permanente al retirar un dominio (P-67 y P-70), y en
M436, los estados de la configuración de dominios, con `ninguno` para el
retiro intencional de todos. En M440, las decisiones de T1.3 sumaron dos
dependencias a T1.2, sin cambiar P-64 a P-73:

- cada invitación registra la administradora que la emitió, y no se borra
  (P-58 de T1.3);
- el enlace «Administración» lleva a «Cuentas» (P-56 de T1.3).

Detalle en el
[diseño de T1.2](../openspec/changes/archive/2026-11-29-gl-04-invitaciones-cuentas/design.md).

| # | Decisión | Estado |
|---|---|---|
| P-64 | Se invita a líderes y administradoras; la cuenta se crea en estado invitado antes de enviar el enlace, y la persona acepta y establece su propia contraseña. Sin autorregistro público ni cuentas de personas acompañadas en el MVP. Quien invita elige «Líder» o «Administradora», y la cuenta no puede usar ese rol hasta aceptar (M433). Cambiar el rol de una cuenta existente sigue en I7 | **aprobada** (M432; rol confirmado en M433) |
| P-65 | Cuenta invitada en `users`, con `password_digest` nulo, y tabla `invitations` con una vigente por cuenta; «activa» exige contraseña; sin vínculo con `people` | **aprobada** (M432) |
| P-66 | El enlace vence a las 72 horas; reenviar genera un token nuevo e invalida el anterior; la base guarda solo el resumen del token | **aprobada** (M432) |
| P-67 | Solo dominios corporativos incluidos en la configuración (ajustada por P-114, sección 5.15: cualquier dominio nombrado, también proveedores públicos); sin dominios configurados no se envían invitaciones; no se exige Google Workspace (ADR-2 abierta). Retirar un dominio revoca para siempre sus invitaciones pendientes, que no reviven si vuelve (M434). Mecanismo: la base recuerda los períodos de cada dominio y reconcilia antes de cada operación; un retiro no observado depende de pasos operativos documentados. Estados (M436): lista válida; `ninguno` como valor único, retiro intencional de todos, que revoca todo para siempre; configuración inválida (ausente, vacía, solo espacios, entradas inválidas o `ninguno` mezclado), que bloquea sin reconciliar ni revocar, y al corregirse vuelven a funcionar las no revocadas ni vencidas. Quitar por error un dominio de una lista válida también lo revoca | **aprobada** (M432; revocación en M434; estados en M436) |
| P-68 | Confirmar el correo antes de enviar; con sesión de otra cuenta, pedir que la cierre; corregir el correo de una cuenta invitada invalida el enlace anterior y emite uno nuevo | **aprobada** (M432) |
| P-69 | Después de aceptar se vuelve al inicio de sesión, sin iniciar sesión automáticamente | **aprobada** (M432) |
| P-70 | Enlace inválido: misma respuesta 404 y mensaje para inexistentes, usados, vencidos o reemplazados; límite por IP; token en la consulta filtrada; `no-referrer` y `no-store`. Si un dominio deja de estar permitido, sus invitaciones pendientes dejan de poder aceptarse, y en M434, quedan revocadas para siempre. Con configuración inválida, los enlaces responden con el mismo 404, sin revocar (M436). Revisar los logs del proxy de Render antes del despliegue: bloqueo de producción hasta confirmar que el token no queda expuesto | **aprobada con condiciones** (M433) |
| P-71 | T1.2 no se publica en producción hasta que ADR-8 esté resuelta y el envío de correo esté configurado y verificado | **aprobada** (M432) |
| P-72 | Rutas `/administracion/cuentas` (listado, nueva, invitar con confirmación, reenviar, y editar y corregir el correo de una invitada) y `/invitaciones/aceptar` (GET y PATCH, públicas y declaradas); revisadas sin conflictos en M432 | **aprobada** (M433) |
| P-73 | No se asignan cuentas invitadas, solo las que aceptaron; T1.2 se implementa antes que T1.3 | **aprobada** (M432) |

### 5.7. GL-18, T7.1 (decisiones de Pablo del 06/12/2026)

Baja y reactivación de personas. Aprobarlas no autoriza implementar
(tarea 0.4). Detalle en el
[diseño de GL-18](../openspec/changes/archive/2026-12-06-gl-18-baja-reactivacion-personas/design.md).

| # | Decisión | Estado |
|---|---|---|
| P-74 | Dar de baja conserva las asignaciones activas, sin borrar asignaciones ni entradas; al reactivar, los líderes con asignación activa recuperan la visibilidad que les corresponde por las reglas vigentes | decidida |
| P-75 | Confirmación del navegador solo para «Dar de baja»; «Reactivar» no la pide | decidida |
| P-76 | Sin filtro: el listado de administración ya incluye personas activas e inactivas con su estado | decidida |
| P-77 | Sin registro de quién y cuándo dio de baja, y sin migración | decidida |
| P-78 | Rutas `PATCH /administracion/personas/:id/baja` y `PATCH /administracion/personas/:id/reactivar` | decidida |

### 5.8. GL-19, primer incremento de I4 (decisiones de Pablo del 06/12/2026)

Compartir y revocar una entrada lista. Aprobarlas no autoriza implementar
(tarea 0.4). Detalle en el
[diseño de GL-19](../openspec/changes/archive/2026-12-06-gl-19-compartir-revocar-entradas/design.md).

| # | Decisión | Estado |
|---|---|---|
| P-79 | Cada compartición queda ligada a la asignación activa concreta del destinatario; al terminarla pierde el acceso, y una reasignación no lo restaura: hace falta compartir de nuevo (resuelve la propuesta adicional de ADR-4) | decidida |
| P-80 | Con la persona inactiva no se lee ni se comparte; al reactivarla, la lectura vuelve solo si siguen vigentes la asignación y la compartición | decidida |
| P-81 | El autor revoca sin motivo; el motivo de la revocación administrativa (AM-3) queda para I8 | decidida |
| P-82 | El destinatario ve la versión vigente de la entrada, sin copias | decidida |
| P-83 | Selector de un destinatario por acción en el detalle de la entrada; la revocación pide confirmación | decidida |
| P-84 | «Lista · compartida con N» para el autor y «Compartida por <Autor> · solo lectura» para el destinatario | decidida |
| P-85 | Sin T4.2: la ficha no muestra a los otros líderes; el selector del detalle muestra solo los destinatarios elegibles | decidida |
| P-86 | El autor revoca desde el detalle de su entrada, también sin asignación | decidida |
| P-87 | Una entrada puede tener varias comparticiones vigentes independientes, cada una ligada a su asignación y revocable por separado (precisión de D2 y ADR-4) | confirmada |

### 5.9. GL-23, T4.2 (aprobadas por Pablo, M781)

Propuestas por el asistente siguiendo 1.18 y PT-12 y aprobadas por Pablo
sin cambios el 08/12/2026 (M781, tarea 0.3). P-85 queda reemplazada en su primera parte: la ficha ahora
nombra a los otros líderes; el selector del detalle no cambia.

| # | Decisión | Estado |
|---|---|---|
| P-88 | Una línea «Otros líderes: …» en el encabezado de la ficha, debajo del rol y el equipo | aprobada |
| P-89 | Solo líderes con cuenta y asignación activas con la persona (ni invitadas ni desactivadas), sin la cuenta que mira, ordenados por nombre; una administradora asignada cuenta como líder (1.21) | aprobada |
| P-90 | Sin otros líderes, la línea no se muestra | aprobada |
| P-91 | Solo nombres: sin correos, enlaces ni acciones; la ficha no ofrece compartir | aprobada |

### 5.10. GL-24, I5 (decisiones de Pablo, 08/12/2026, M797)

Las decisiones que el Anexo G marcaba como bloqueantes de I5 ya estaban
resueltas en el Anexo C: datos mínimos del autor sin asignación (AM-1) y
motivo opcional al revocar, fijado en P-81 como revocación sin motivo.
Faltaba dónde mostrar las entradas; Pablo eligió las opciones recomendadas
por el asistente.

| # | Decisión | Estado |
|---|---|---|
| P-92 | Una sección «Entradas sobre personas que ya no acompañás» en «Personas», debajo del listado y solo si hay alguna; cada fila enlaza al detalle, nunca a la ficha | decidida |
| P-93 | Solo entradas propias, borradores incluidos, sobre personas con la asignación terminada y sin otra activa; una persona inactiva con la asignación activa no entra | decidida |
| P-94 | Cada fila muestra el nombre de la persona, la fecha del hecho, el estado y los primeros 80 caracteres del contexto | decidida |

### 5.11. GL-25, I6 (decisiones de Pablo, 08/12/2026, M817)

I6 no tenía decisiones bloqueantes. Antes de editar, el asistente reunió
en una sola consulta los puntos que cambiaban el alcance; Pablo eligió las
opciones recomendadas.

| # | Decisión | Estado |
|---|---|---|
| P-95 | Filtros del feed solo por estado, señal y dimensión (4.6, 5.2); sin los filtros por origen y persona del mock 4 | decidida |
| P-96 | En la ficha, los filtros recortan solo la cronología; el resumen por dimensión no cambia | decidida |
| P-97 | 20 entradas por página, con «Anterior», «Siguiente» y «Página N de M», conservando los filtros | decidida |

### 5.12. GL-26, I7 (decisiones de Pablo, 09/12/2026, M828)

El Anexo G marcaba como bloqueante de I7 cómo se otorga o se quita el rol
de administrador. Antes de editar, el asistente reunió en una sola
consulta los puntos que cambiaban el alcance; Pablo eligió las opciones
recomendadas.

| # | Decisión | Estado |
|---|---|---|
| P-98 | El rol se cambia en la cuenta activa, desde el listado de cuentas, entre «Líder» y «Administradora», con confirmación; la última administradora activa no puede perderlo | decidida |
| P-99 | Solo desactivar cuentas; sin reactivación en este incremento | decidida |
| P-100 | Ninguna administradora desactiva su propia cuenta ni se quita el rol | decidida |
| P-101 | Solo se desactivan cuentas activas; las invitadas siguen con su flujo | decidida |

### 5.13. GL-28, I8 (decisiones de Pablo, 09/12/2026, M849)

El Anexo G marcaba como bloqueante de I8 qué metadatos ve el
administrador (detalle de AM-3). El asistente analizó I8 antes de editar
(M847) y propuso una recomendación por cada decisión pendiente; Pablo las
aprobó al pedir la implementación (M849). Detalle en el
[ticket de GL-28](tickets/GL-28-revocacion-administrativa.md).

| # | Decisión | Estado |
|---|---|---|
| P-102 | Metadatos: nombres de la persona, del autor y del destinatario, y fecha y hora de la compartición; sin correos, por minimización de datos; nunca contenido ni fecha del hecho | decidida |
| P-103 | Una sección «Comparticiones» en la navegación interna de la administración, con todas las vigentes, de la más reciente a la más antigua, sin filtros | decidida |
| P-104 | Vigente: sin revocar y con la asignación del destinatario activa, también con la persona inactiva; sin las de asignaciones terminadas | decidida |
| P-105 | Motivo obligatorio para la administración, texto libre sin límite de largo y sin espacios solos, como el contexto de una entrada; no sobrescribe una revocación anterior; el autor sigue sin motivo (P-81) | decidida |
| P-106 | El motivo no se muestra en ninguna vista y se filtra en los logs | decidida |
| P-107 | Sin historial de revocadas ni notificaciones | decidida |
| P-108 | Motivo en el formulario de cada fila, confirmación del navegador y 20 por página, como P-83, GL-26 y P-97 | decidida |
| P-109 | En PT-1, la administradora queda asignada por otra administradora, porque P-58 le impide asignarse a sí misma | decidida |

### 5.14. GL-29, I9 (aprobadas por Pablo, 09/12/2026, M860)

El asistente analizó I9 (M855) y presentó un plan con cuatro decisiones y
su recomendación (M859); Pablo las aprobó al pedir la implementación
(M860). Detalle en el
[ticket de GL-29](tickets/GL-29-respaldo-y-errores.md).

| # | Decisión | Estado |
|---|---|---|
| P-110 | Un solo ticket, GL-29, para T9.3 y T9.4 | aprobada |
| P-111 | Errores solo en los logs internos, sin servicio externo (ADR-8, RN-5) | aprobada |
| P-112 | Un error de base de datos sin manejar se registra con la clase, el código de PostgreSQL, el `request_id` y el backtrace, sin el mensaje ni la causa original, y responde 500; los demás errores no cambian | aprobada |
| P-113 | T9.3 cumplida con alcance acotado; los respaldos periódicos, la retención y el vencimiento de la base gratuita quedan fuera | aprobada |

### 5.15. GL-30, dominios de invitación (aprobada por Pablo, 09/12/2026, M876)

Pablo pidió sumar `auntap.com` y `gmail.com` (M875). El asistente señaló
antes de editar que `gmail.com` contradecía P-67, que permitía solo
dominios corporativos, y propuso este ajuste; Pablo lo aprobó (M876).
Detalle en el [ticket de GL-30](tickets/GL-30-dominios-invitacion.md).

| # | Decisión | Estado |
|---|---|---|
| P-114 | Ajusta P-67: se permiten los dominios incluidos explícitamente en la configuración, también proveedores públicos como `gmail.com`, siempre por invitación de una administradora; lo demás de P-67 no cambia | aprobada |

## 6. Próximo paso

1. GL-13: cerrado. Implementado, verificado y archivado, con el archivo
   en `68f74cc`. Su merge en `feature/entrega-2-pp` (`e6fce0b`) se revirtió
   con `3dc4e90`, y el PR #9 se cerró sin merge. La comprobación manual
   (tarea 3.3) quedó cerrada con la conformidad de Pablo en M272.
2. GL-15: integrado en `feature/entrega-final-pp` con el CI remoto en
   verde sobre `cebc659` y archivado el 19/11/2026; el delta de GL-14 ya
   está ajustado (tarea 4.4). Todas sus tareas están completas, incluida
   la revisión del borrador (tarea 0.3).
3. GL-16 y GL-14: cerrados. Publicados en `d2c6db4` y `ca2d5da`, con
   el CI remoto en verde, y archivados el 21/11/2026 (M401).
4. Demo: según Pablo, el deploy final de Render llegó a `66247bc` desde
   `feature/entrega-final-pp` (fecha del deploy no verificada). Antes,
   Render había desplegado `a721699`.
   - **Deploy:** el primer build de ese commit falló porque la tarea demo
     encontró dos cuentas fuera del conjunto demo y se negó sin crear ni
     modificar registros. Pablo quitó `GROWTH_LOG_DEMO_INSTANCE`, y el
     build siguiente solo migró y terminó con éxito.
   - **Datos de la demo:** sin esa variable, el build ya no carga ni
     revisa los datos de la demo.
   - **Acceso con `66247bc`:** según Pablo, el 09/12/2026 inició sesión
     desde Brave con Lucía Demo, Martín Demo y la cuenta administradora.
     La base tiene cuentas fuera del conjunto demo y su contenido completo
     no se verificó.
   - **Paso de entrega:** comprobar el recorrido que se va a mostrar.
5. Fecha de la entrega: Pablo decidió que se realiza entre el 08/12/2026
   y el 09/12/2026. **Paso de entrega:** completar el Typeform
   («Entrega final») con el enlace de la rama `feature/entrega-final-pp`.
6. GL-11, tarea 3.3: al cierre de esta entrega (M245). Sus dependencias
   están cumplidas para la comprobación local: GL-04 está implementado,
   publicado y archivado en esta rama (T1.2 y T1.3). En ese momento T1.2
   no estaba desplegada por ADR-8; según el estado informado por Pablo, figura en el código desplegado en Render (desde `a721699`; último deploy confirmado: `66247bc`); no se validó directamente desde Render. En M540 se preparó el entorno
   local con datos ficticios y se aclaró que «no cambiaron» significa que
   GL-11 no introdujo regresiones respecto del diseño vigente aprobado en
   GL-13 y GL-15. La comprobación de Pablo resultó conforme (M558); la 4.1
   quedó supersedida y la 4.2 no aplicable (M560), y el cambio se archivó
   en M561. El cierre se publicó en esta rama en
   `259e6bd7086f4718b440768cda00a65661c98f9d`, con push fast-forward, y el CI
   [47123307431](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47123307431) terminó en verde (M572). GL-11 queda cerrado.
7. GL-17: revisado por Pablo, con P-54 y P-55 aprobadas (tarea 0.3,
   M415), implementado (M417), con la conformidad visual de Pablo (M420),
   publicado en `1c2f513` con el CI en verde (M424) y archivado el
   22/11/2026 (M425). Cerrado. El
   listado que empieza bajo en móvil y el quiebre de la cabecera entre
   unos 600 y 767 px quedan como hallazgos separados, fuera de GL-17.
8. GL-04 (T1.3): Pablo decidió P-56 a P-63 (M440 y M441; tarea 0.3
   completa). El 01/12/2026 aprobó implementar (tarea 0.4), después de
   T1.2 (P-73), y T1.3 quedó implementada y verificada en local: `bin/ci`
   en código 0 (tarea 3.1), su conformidad visual (tarea 3.2) y el
   registro en el diseño (tarea 3.3). El 02/12/2026 se publicó en esta
   rama: commit `32a48fe40522d9eedb498ee6c44a271580c1dc38`, CI
   [46890045293](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46890045293) en verde (4.1). Se
   archivó en
   `openspec/changes/archive/2026-12-02-gl-04-administracion-personas-asignaciones/`,
   con el commit `4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3`, también
   publicado, y el CI [46939878402](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46939878402) en
   verde (4.2). Cerrado en la rama. **Despliegue:** según el estado informado por Pablo, figura en el código desplegado en Render (desde `a721699`; último deploy confirmado: `66247bc`); no se validó directamente desde Render.
9. GL-04 (T1.2): Pablo decidió P-64 a P-73 (M432 y M433; tarea 0.3
   completa). En M440 sumó las dependencias de T1.3: la atribución de
   invitaciones y el enlace a «Cuentas». En M442 autorizó implementar, y
   quedó implementada en local.
   - **M443:** se corrigió el desvío de P-73, se actualizó puma a 8.0.4 y
     se ajustó Capybara para Chrome 158. `bin/ci` terminó en código 0
     (tarea 3.1).
   - **M444:** Pablo aprobó el conflicto de GL-08 para la cuenta
     desactivada sin su asignación. Se prepararon las capturas de la tarea
     3.2.
   - **M445:** Pablo dio su conformidad visual (tarea 3.2). Queda
     pendiente el grupo 4: commit, push y CI remoto, archivo y producción,
     cada paso con su autorización.
   - **M446 a M452:** commit `5ff4380`, solo de T1.2, publicado con
     push fast-forward. CI [46270637774](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46270637774) en verde (tarea 4.1).
   - **M454:** archivado en
     `openspec/changes/archive/2026-11-29-gl-04-invitaciones-cuentas`, con
     los deltas aplicados a las specs principales (tarea 4.2).
   - **M455 y M456:** commit del archivo `4cad893`, publicado. CI [46278607769](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46278607769)
     en verde.
   - **M458 a M461:** commit `d5e2f1d` con el registro de esa
     publicación, publicado. CI [46327206154](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46327206154) en verde.
   - **M462 a M470:** commit `98e271b` con el registro de M458 a M461,
     publicado. Su CI [46400665062](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46400665062) falló solo en scan_ruby, por
     GHSA-pf93-24xc-xgxc en `websocket-driver` 0.8.2.
   - **M471 a M476:** `Gemfile.lock` con `websocket-driver` 0.9.1 y
     `websocket-extensions` 0.2.0, commit `68f0ac1`, publicado. CI [46404392451](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46404392451) en verde.
   - **M477 a M479:** commit `83ec26b` con el registro de M462 a M476,
     publicado. CI [46412578112](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46412578112) en verde.
   - **M480 a M484:** commit `68f6716` con el registro de M477 a M479,
     publicado. CI [46418350222](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46418350222) en verde. M484 repitió el
     pedido de push y no se ejecutó.
   - **M485 a M490:** commit `498f50c` con el registro de M480 a M484,
     publicado. CI [46488327322](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46488327322) en verde. M485 se detuvo por la
     numeración y M488 no se ejecutó, sin autorización explícita.
   - **M491 a M495:** commit `be1fad8` con el registro de M485 a M490,
     publicado. CI [46494435898](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46494435898): el intento 1 falló en una prueba
     de sistema intermitente; el intento 2, iniciado por el asistente de
     ChatGPT con su integración de GitHub, en verde. M492 repitió M491.
   - **M496 a M502:** commit `e8b272e` con el registro de M491 a M495,
     publicado. CI [46532779595](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46532779595) en verde. M496, M497 y M499 se
     detuvieron por la atribución del intento 2, resuelta en M500.
   - **Producción:** el despliegue esperaba ADR-8 (P-71) y la revisión
     de los logs del proxy de Render (P-70), con
     `config.x.invitations.delivery_ready` como bloqueo. GL-22 resolvió
     ADR-8 con la API de Gmail, cubrió P-70 con la alternativa de M728 y
     habilitó el envío. Según el estado informado por Pablo, figura en el código desplegado en Render (desde `a721699`; último deploy confirmado: `66247bc`); no se validó directamente desde Render, y una invitación a
     `wpify.app` se aceptó en producción (GL-22, punto 13).
   - Por P-73, T1.3 va después.
10. GL-18 (T7.1): P-74 a P-78 resueltas (tarea 0.3) e implementado y
    verificado en local (M608): `bin/ci` en código 0, con 662 ejemplos y 0
    fallas, y conformidad visual de Pablo (tarea 3.2, M610), con
    observaciones menores no bloqueantes. Publicado en `935b5e9`, con el CI
    [47661073034](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47661073034) en verde (4.1), y
    archivado en M619 (4.2). El cierre se publicó en `2434dcc`, con el CI
    [47663926737](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47663926737) en verde en el intento 2
    (el intento 1 falló solo en `test`, por una falla intermitente de
    Selenium en una prueba de T1.3). Cerrado en la rama. Según el estado
    informado por Pablo, figura en el código desplegado en Render (desde
    `a721699`; último deploy confirmado: `66247bc`); no se validó directamente desde Render.
    Depende solo de T1.3, ya cerrada; GL-03 y GL-05, archivados, son
    antecedentes, no dependencias. No necesita ADR-8 ni despliegue.
11. GL-19 (primer incremento de I4): publicado y archivado, con P-79 a
    P-87 resueltas (tarea 0.3), `bin/ci` local en verde (699 ejemplos, 0
    fallos), conformidad visual de Pablo (tarea 3.2), commit `46e0ff4` y
    CI [47676809546](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47676809546) en `success` (tarea 4.1), y archivado en M650 (tarea 4.2).
    El cierre `88aecf7` tiene el CI [47679090270](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47679090270) en verde en el intento 2.
    El seguimiento `bf109b0` tiene el CI [47706478202](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47706478202) en verde al primer intento.
    Quedan fuera
    el feed (I6), la vista del autor sin asignación (I5), la revocación
    administrativa (I8) y T4.2.
12. GL-21 (encabezado del inicio de sesión): pedido por Pablo en M688,
    antes del deploy del 09/12, dentro de P-40 y sin funcionalidad nueva;
    orden del encabezado corregido en M689. Implementado y verificado en
    local: `bin/ci` en código 0 con 704 ejemplos y 0 fallos (tarea 3.1) y
    conformidad visual de Pablo, con observaciones menores no bloqueantes
    (tarea 3.2, M692). Publicado en `0b6f1c5`: su CI falló solo en
    `scan_ruby` por avisos nuevos de `websocket-driver`, y el CI
    [47832866858](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47832866858) sobre `9b3515b`, que incluye GL-21 y la
    actualización a 0.9.2, terminó en `success` (tarea 4.1), y se archivó
    en M710 (tarea 4.2). Está incluido en `a721699`, desplegado según
    Pablo (punto 4).
13. GL-22 (correo de invitaciones en producción): pedido por Pablo en M717
    y adaptado en M719 a la API de Gmail con OAuth 2.0 y solo
    `gmail.send`, sin SMTP ni contraseñas. Implementado y verificado en
    local, sin commit: 20 ejemplos de GL-22 en verde, `zeitwerk:check` en
    verde, `bin/bundler-audit update` en código 0 y `bin/ci` en código 1 en
    la primera corrida, por un fallo intermitente ajeno en
    `spec/system/people_listing_spec.rb`, y en código 0 en la segunda, con
    724 ejemplos y 0 fallos (tareas 1.5 y 3.1). En Render, según Pablo
    (M725), las variables OAuth, el remitente y los dominios de P-67 se
    guardaron con «Save only». Estado al 08/12/2026:
    - **Publicado:** commit `d1206a4` (M738 y M739), con el CI remoto en
      verde ([47979546532](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47979546532),
      734 ejemplos, 0 fallos; M740 y M741). Ese commit tiene
      `delivery_ready` en `false`.
    - **Render, según Pablo:** el servicio Production está Live en
      `d1206a4`, y las variables OAuth nuevas se guardaron antes de ese
      deploy. El commit Live no debe confundirse con la rama vinculada
      (linked branch) del servicio, que no se registra aquí porque no se
      confirmó en el panel. Las tareas de correo no se ejecutaron desde el
      servicio: el plan no ofrece Shell.
    - **Validación local, según Pablo (M744):** con los valores ingresados
      sin eco y el hostname cargado a mano para esa prueba,
      `growth_log:correo:estado` terminó en código 0, con todas las
      variables presentes y ninguna faltante, y `growth_log:correo:oauth`
      en código 0, con solo el permiso `gmail.send`. El asistente no vio
      esas salidas. Las tareas 3.2 y 3.3 siguen abiertas.
    - **Activación (M745):** `delivery_ready` en `true` en
      `config/environments/production.rb`, publicada en `d7a0590` con el
      CI remoto en verde
      ([48061677273](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48061677273),
      734 ejemplos, 0 fallos; 4.1).
    - **Arreglo del origen nulo:** el primer intento de aceptar en
      producción respondió 422 por `Origin: null`. `Referrer-Policy` pasó
      de `no-referrer` a `same-origin`, sin cambiar CSRF, en `a721699`,
      con el CI remoto en verde
      ([48105451193](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48105451193),
      741 ejemplos, 0 fallos).
    - **Deploy, según Pablo (4.2):** el primer deploy de `a721699` falló
      en `bin/render-build.sh`. La tarea demo encontró dos cuentas fuera
      del conjunto demo y se negó sin crear ni modificar registros. Pablo
      quitó `GROWTH_LOG_DEMO_INSTANCE` de Render y el deploy siguiente
      terminó con éxito.
    - **Prueba en producción, según Pablo (3.5):** la persona invitada
      ingresó el código, eligió contraseña, activó la cuenta e inició
      sesión en Personas, sin personas asignadas todavía; la invitación
      quedó consumida. No confirma la ejecución de las tareas de correo
      desde Render, que no tiene Shell.
    - **Cierre sin Shell (M771):** Pablo dio por satisfechas 3.2 y 3.3
      con alcance reducido: envío y activación de punta a punta solo con
      `wpify.app`, y `wpify.app,lidr.co` informada como guardada en
      Render. Las tareas de correo no se ejecutaron desde Render.
    - **Seguimiento fuera de la prueba controlada:** `lidr.co` no se
      probó; lo probarán los usuarios más adelante.
    - **Archivo (4.3):** el primer intento se revirtió por la longitud
      de tres requisitos del delta. En M772 se acortaron, con el detalle
      pasado a escenarios sin cambiar su significado, y el cambio se
      archivó, con la validación estricta en 24 de 24. La administración de
    Workspace solo intervendría si la validación muestra un bloqueo de los
    controles de API; hoy no hay ninguno observado. Sigue abierto si la
    demo de Render cuenta como producción a efectos de P-71. Después, el
    código de invitación salió de la URL: enlace genérico y código manual
    por POST (`invitation_code`), filtrado de los logs de Rails, con
    `bin/ci` en código 0 y 734 ejemplos (3.7). Pablo aceptó ese flujo,
    solo para GL-22, como alternativa a la revisión de los logs del proxy
    de P-70 (M728; 3.4 y 3.8). Los logs de Render no se inspeccionaron y
    el texto general de P-70 no cambia.
14. GL-23 (T4.2, nombres de los otros líderes en la ficha): pedido por
    Pablo el 08/12/2026, implementado y verificado (`bin/ci` en código 0
    con 746 ejemplos y 0 fallos). Pablo aprobó P-88 a P-91 y dio su
    conformidad visual sobre la captura real de la ficha (M781). Publicado
    en `6898279`, con el CI remoto en verde según Pablo (4.1). Pablo
    había decidido no desplegarlo para esta entrega, porque no es un
    requisito para presentarla (4.2, M790); después **se desplegó en
    `66247bc`**, según Pablo. Archivado en
    `openspec/changes/archive/2026-12-08-gl-23-otros-lideres-ficha/`
    (4.3, M790). Queda abierta 4.2: falta la comprobación en Render.
15. GL-24 (I5, T5.1, autor sin asignación): pedido por Pablo el
    08/12/2026 (M797), con P-92 a P-94 decididas por Pablo, implementado
    y verificado (`bin/ci` en código 0 con 753 ejemplos y 0 fallos), con
    la conformidad visual de Pablo (M799). Publicado en `355ed01`, con el
    CI remoto en verde según Pablo (4.1). Pablo había decidido no
    desplegarlo para esta entrega (4.2, M806); después **se desplegó en
    `66247bc`**, según Pablo. Archivado en
    `openspec/changes/archive/2026-12-08-gl-24-autor-sin-asignacion/`
    (4.3, M806). Queda abierta 4.2: falta la comprobación en Render.
16. GL-25 (I6, feed y filtros): pedido por Pablo el 08/12/2026 (M817),
    con P-95 a P-97 decididas por Pablo, implementado y verificado
    (`bin/ci` en código 0 con 773 ejemplos y 0 fallos), con la
    conformidad visual de Pablo a 1280 px (M819); el móvil no se revisó.
    Publicado en `5adb46f`, con el CI remoto en verde según Pablo (4.1).
    Pablo había decidido no desplegarlo para esta entrega (4.2, M823);
    después **se desplegó en `66247bc`**, según Pablo. Archivado en
    `openspec/changes/archive/2026-12-08-gl-25-feed-y-filtros/` (4.3,
    M823). Queda abierta 4.2: falta la comprobación en Render.
17. GL-26 (I7: T7.2 a T7.4, ciclo de vida de cuentas): pedido por Pablo
    el 09/12/2026 (M828), con P-98 a P-101 decididas por Pablo,
    implementado y verificado (`bin/ci` en código 0 con 793 ejemplos y 0
    fallos), con la conformidad visual de Pablo a 1280 px (M829); sin
    revisión en móvil. Publicado en `71f9876`, con el CI remoto en verde
    según Pablo (4.1). Pablo había decidido no
    desplegarlo en esta entrega (4.2, M834); después **se desplegó en
    `66247bc`**, según Pablo. Archivado en
    `openspec/changes/archive/2026-12-09-gl-26-ciclo-de-vida-cuentas/`
    (4.3, M834). Queda abierta 4.2: falta la comprobación en Render.
18. GL-28 (I8: T8.1, revocación administrativa): pedido por Pablo el
    09/12/2026 (M849), a partir del análisis previo (M847), con P-102 a
    P-109 aprobadas por Pablo; implementado y verificado en local
    (`bin/ci` en código 0 con 818 ejemplos y 0 fallos), con la
    conformidad visual de Pablo a 1280 y 375 px y del motivo vacío a
    375 px (M850). Publicado en `a6cb857`, con el CI remoto en verde según
    Pablo (4.1). Pablo decidió desplegarlo en el despliegue final
    conjunto (4.2, M854), que llegó a `66247bc`: **está desplegado**. Archivado en
    `openspec/changes/archive/2026-12-09-gl-28-revocacion-administrativa/` (4.3, M854).
19. GL-29 (I9: T9.3 y T9.4, restauración probada y errores sin
    feedback): pedido por Pablo el 09/12/2026 (M860), con P-110 a P-113
    aprobadas por Pablo; implementado y verificado en local (`bin/ci` en
    código 0 con 821 ejemplos y 0 fallos). Publicado en `4ecc443`, con el
    CI remoto en verde según Pablo (4.1, M865). Pablo decidió desplegarlo en el despliegue final
    conjunto (4.2, M866), que llegó a `66247bc`: **está desplegado**. Archivado en
    `openspec/changes/archive/2026-12-09-gl-29-respaldo-y-errores/` (4.3,
    M866).
20. GL-30 (dominios de invitación explícitos, P-114): pedido por Pablo el
    09/12/2026 (M875) y aprobado en M876; implementado y verificado en
    local, sin cambios de código. Publicado en `6ceefd7`, con el CI remoto
    en verde según Pablo (4.1, M879), y archivado en
    `openspec/changes/archive/2026-12-09-gl-30-dominios-invitacion/` (4.3,
    M879). **Está desplegado** en el despliegue final conjunto, que llegó
    a `66247bc` (4.2). No se verificó si
    `wpify.app,lidr.co,auntap.com,gmail.com` está aplicada en Render; esa
    comprobación queda a cargo de Pablo.
    Siguen T9.1 y, fuera de T9.3, los respaldos periódicos, la retención
    y el vencimiento de la base gratuita de Render.
21. GL-31 (`addressable` 2.10.0): mantenimiento de seguridad pedido por
    Pablo el 10/12/2026 (M913), después de que los CI de `0e6667c` y `ac17049`
    fallaran solo en `scan_ruby` por 14 avisos contra `addressable` 2.9.2.
    Solo cambia `Gemfile.lock`. Implementado y verificado en local
    (`bin/bundler-audit` sin vulnerabilidades; `bin/ci` en código 0 con
    827 ejemplos y 0 fallos). Publicado en `c63903d` (M914), con el CI
    [48441144115](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48441144115) en verde y 827 ejemplos
    (M916), y archivado en
    `openspec/changes/archive/2026-12-09-gl-31-addressable-2-10-0/` (M918).
    El cierre documental se publicó en `130c25e` (M920), con el CI
    [48443093314](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48443093314) en verde y 827 ejemplos (M921).
    Sin deploy: la gema está solo en el grupo `:test`.

GL-13 (M264), GL-15 (18/11/2026, pedido sin número), GL-14 (M395),
GL-17 (M417, grupos 1 a 3), T1.2 de GL-04 (M442), T1.3 de GL-04
(01/12/2026), GL-18 (M608), GL-19 (M638), GL-21 (M688), GL-22 (M717 y
M719), GL-23 (08/12/2026), GL-24 (M797), GL-25 (M817), GL-26 (M828) y
GL-28 (M849), GL-29 (M860) y GL-30 (M876) tienen autorización para implementar. GL-18 y GL-19 están
publicados y archivados; GL-21 está publicado, con el CI remoto en verde,
y archivado; GL-22 está publicado y desplegado con el envío habilitado
(`d7a0590` y `a721699`), con la invitación y la aceptación comprobadas
en producción solo con `wpify.app`, según Pablo. 3.2 y 3.3 están cerradas
por su decisión con alcance reducido (M771), `lidr.co` queda en
seguimiento y el cambio está archivado (M772).
