# prompts.md — Growth Log

Índice de los registros de prompts. La entrega 2 se registra por etapa en
[docs/prompts/](docs/prompts/); la entrega 1 se conserva abajo sin cambios.

## Entrega final

Índice vivo de la entrega final. Usa el mismo procedimiento literal que la
entrega 2: un registro por etapa en [docs/prompts/](docs/prompts/). La
sección «Entrega 2» queda cerrada y no se modifica. La secuencia está en
el plan de la entrega final, `docs/plan-entrega-final.md`. Ese plan es
transversal: quedó fuera de los commits de GL-13 y se versiona en el mismo
cambio que este índice.

| Etapa | Mensajes | Resultado | Registro |
|---|---|---|---|
| GL-13. Dirección visual | M250–M257, M261–M287 | borrador SDD con el ticket, el cambio `gl-13-direccion-visual` (capability nueva `visual-language`) y el plan de la entrega final con P-34 a P-40 abiertas; M250 fue reemplazado por M254 (M254). Mejoras propuestas del listado «Personas», con deltas de `people-browsing`, `feedback-capture` y `authorization` y P-41 a P-45 abiertas; la referencia la confirmó M256 (M255 y M256). `openspec validate --all --strict` en verde; sin implementar y sin commit. Separado en M257: las mejoras funcionales del listado pasaron a GL-14, y P-36 y P-37 quedaron resueltas. P-34, P-35 y P-38 a P-40 decididas, con un delta `ADDED` de `people-browsing` para el aviso de la ficha y sin autorizar la implementación (M261). Diffs copiados a `~/Descargas` (M262). Redacción del aviso de la ficha corregida en `people-browsing` y `visual-language` (M263). Implementación autorizada; la contradicción entre P-40, P-34 y la spec de GL-11 se resolvió con Pablo y GL-13 quedó implementado en local, con `bin/ci` en código 0 y 400 ejemplos, sin commit (M264). Corregidos los hallazgos de la revisión visual: la cabecera a 375 px en dos filas, los radios internos en terracota y el color previo del texto de los campos del login, que GL-11 no comparte; sin commit (M265). P-40 precisada: «Iniciar sesión» es un botón común, con su color de texto `#2b2320`, y los campos del login conservan el texto negro; prueba ampliada, sin cambios de CSS (M266). El registro de M266 enlaza las 16 capturas de M265 (`~/Descargas/gl-13-capturas/m265/`, fuera del repositorio) como evidencia del estado sin cambios (M267). Pregunta sobre las capturas (M268) y revisión final de solo lectura (M269). `bin/ci` con código 0 después de M266: 403 ejemplos y 0 fallos, sin `bundler-audit update` y con el árbol intacto (M270, registrado en M271). Conformidad visual de Pablo sobre las capturas de M265 a 1280 y 375 px; tarea 3.3 cerrada (M272). Paquete de revisión en `~/Descargas` (M273). Estados de la propuesta, el diseño y las tareas actualizados; 0.4 sigue abierta por falta de evidencia; enlaces a GL-14 pasados a texto; candidato de publicación preparado sin el plan transversal (M274). Reenvío idéntico de M274, sin cambios (M275). Enlaces al plan pasados a texto, con el plan fuera del candidato; 0.4 cerrada con M264 como evidencia; candidato regenerado (M276). Viñeta de M260 y fila de M260 en el README de GL-13 reescritas sin remitir a M248 y M249; candidato regenerado (M277). Publicado: commit `c7d4165`, PR #8 y CI remoto en verde con 403 ejemplos y 0 fallos; sin merge ni archivo (M278). Reenvío idéntico de M278, sin cambios (M279). Cierre documental de la publicación (M280), publicado en el PR #8 con el commit `e45e1b8` y CI en verde (M281). PR #8 mergeado en `feature/entrega-2-pp` con `e6fce0b`; cambio archivado en local, con la spec nueva `visual-language` y el aviso de la ficha en `people-browsing`, sin commit (M282). Reenvío idéntico de M282, sin cambios (M283). Estados, tarea 4.2 y próximo paso del plan actualizados al merge y al archivo local; M280 a M283 registrados (M284). Fila de GL-13 del plan corregida y candidato del commit de cierre preparado como patch (M285). Archivo publicado: commit `68f74cc` en `feature/entrega-final-pp`, con push (M286). PR #9 hacia `feature/entrega-2-pp` para ejecutar el CI sobre `68f74cc`, en verde ([43939186173](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43939186173)) (M287). M285 a M287 todavía no tienen registro propio (ver abajo). El 17/11/2026, en pedidos todavía sin numerar, el merge de GL-13 se retiró de `feature/entrega-2-pp` con el revert `3dc4e90` y el PR #9 se cerró sin merge; GL-13 sigue en `feature/entrega-final-pp` | [GL-13](docs/prompts/GL-13/README.md) |
| GL-14. Mejoras del listado «Personas» | M257–M259, M383, M389, M391 y M395–M402 | separación de GL-13 y borrador SDD con el ticket y el cambio `gl-14-mejoras-listado-personas`, con deltas de `people-browsing`, `feedback-capture` y `authorization`; decisiones 1 a 9 aprobadas por Pablo (P-41 a P-45) y P-46 a P-53 abiertas (M257). P-46 a P-53 aprobadas, deltas ajustados y `CLAUDE.md` remitido al plan de cada entrega (M258). Interpretaciones de P-51 y P-53 confirmadas (M259). `openspec validate --all --strict` en verde; sin implementar. En la revisión de la tarea 0.4, Pablo decidió conservar los textos de GL-14 en los escenarios restaurados (M383) y dio su conformidad al borrador, con la 0.4 completada el 21/11/2026 (M389). Revisión de solo lectura para decidir la 0.6 (M391). Implementación autorizada para los grupos 1 a 3 (tarea 0.6) y hecha en local: 463 ejemplos y 0 fallos; `bin/ci` en código 1 solo por la versión de Brakeman; sin commit (M395). Desvío de la 3.1 aceptado y conformidad visual de Pablo (3.1 y 3.3 completas); Brakeman actualizado a 8.1.1, que marca Ruby 4.0.9 (CVE-2026-132825), y `bin/ci` sigue en código 1 (M396). Actualización de Ruby a 4.0.10 autorizada y detenida antes de aplicarla, porque necesita más alcance (M397). Ruby 4.0.10 en un cambio de OpenSpec independiente (`gl-16-ruby-4-0-10`), validación 23 de 23 y `bin/ci` en código 0; 3.2 completa (M398). Documentación conciliada con Ruby 4.0.10 y el cambio de Ruby registrado como GL-16, con su ticket y su lugar en el plan (M399; sus pedidos M397 a M400 se registran en esta etapa). Cambio renombrado a `gl-16-ruby-4-0-10` (M400). Publicación de GL-16 (`d2c6db4`) y GL-14 (`ca2d5da`) con push fast-forward, CI [44938564609](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/44938564609) en verde, y archivo de los dos cambios (M401). Evidencia de la 4.1 aclarada: el PR no aplica en la rama de integración (M402). Estado vigente: GL-14 y GL-16 publicados y archivados, con todas sus tareas completas | [GL-14](docs/prompts/GL-14/README.md) |
| GL-15. Formulario completo «+ Feedback» | M318–M339, M343–M365 | antecedente: revisión de H1–H5 que propuso T2.1 (M318). Borrador SDD de GL-15 con validación 23 de 23 (M319). Decisiones de diseño, rutas, aviso, «Cancelar», fecha de hoy y opción B del aviso (M320 a M324; M321, reenvío). Implementación autorizada y corrección del aviso a «Feedback guardado como lista.» (M325 a M327). Verificación local, capturas, ajustes visuales y conformidad visual de Pablo (M328 a M331). Registros de verificación y correcciones previas al commit (M332 a M339; M333 y M338, reenvíos). Commit `bb5db27`, `bin/bundler-audit update` y `bin/ci` con 428 ejemplos, y commit `44d91b2` (M343 a M346). Push y CI habilitado en la rama final con `fda7c00`, en verde (M347 y M348). Registro del CI con `cebc659` (M349). Decisión de integración en `feature/entrega-final-pp`, sin PR ni merge, con `711ee6c` (M350 a M352). Archivo del cambio, ajuste de redacción y del delta de GL-14, publicado con `0472210` (M353 a M359). Revisión y conformidad de la tarea 0.3 y estado final, publicado con `07b464d`, CI en verde ([44525206311](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/44525206311)) (M360 a M364). Pedido de este registro (M365). M340 a M342, fuera del proyecto, sin registro. Estado vigente: implementado, integrado y archivado, con todas sus tareas completas | [GL-15](docs/prompts/GL-15/README.md) |
| Revisión de UI de la entrega final | M404 a M408, M410 a M415, M417, M420 y M423 a M427 | evaluación de UI/UX de «Personas» con Impeccable y Stitch, detenida porque ninguna de las dos está disponible en la sesión (M404); análisis equivalente con una revisión local de las capturas con datos ficticios, con cinco hallazgos priorizados y dos alternativas como maquetas de texto; sin cambios en el producto (M405, registrado en M404). Impeccable 4.10.0 instalado solo para el proyecto, sin hook, y MCP de Stitch configurado con alcance local y la clave en `STITCH_API_KEY`, pendiente de definir (M406). Auditoría con Impeccable sobre las capturas de M395 (14/20, cuatro hallazgos, sin P0 ni P1) y alternativa en un proyecto privado de Stitch, generada solo con texto y datos ficticios; sin cambios en el repositorio (M407, registrado en M408). Borrador documental de GL-17 (`gl-17-presentacion-listado-personas`): total y aviso en dos líneas, y «Registrar la primera» como acción secundaria con los detalles a la derecha desde 40 rem; P-54 y P-55 propuestas; sin validar, sin revisión de Pablo y sin implementar (M408). Correcciones de la revisión: «Total de personas y aviso de privacidad» en 482 caracteres, escenario del corte de 40 rem (640 y 639 px) y coherencia entre el ticket, la propuesta, el diseño, las tareas y el delta; `openspec validate --all --strict` en 22 de 22 (tarea 0.2); sin revisión ni aprobación (M410). Revisión renderizada con Impeccable en el servidor local y Chrome, a 1280, 640, 639 y 375 px y en el estado vacío, con cuentas ficticias. El único aviso automático, `cream-palette`, es un falso positivo por P-34. Hallazgos manuales separados entre los que cubre GL-17 y los que quedan fuera (la cabecera entre unos 600 y 767 px, y el listado que arranca bajo en móvil). Al iniciar sesión se borraron cinco sesiones expiradas y quedó una fila temporal en `login_attempt_counters`; las cuentas y las entradas no cambiaron (M411, registrado en M412). Verificación de GL-17 sin cambios (requisito de 482 caracteres y corte de 40 rem ya cubiertos en M410), registro de M411 y `openspec validate --all --strict` en 22 de 22 (M412). Numeración por posición, confirmada por Pablo en M412 y M413; no se numeran «logut» y «logout» ni la respuesta con la contraseña. Salvedades de numeración quitadas de M407, M408, M410, el README y este índice (M413), y del registro del diseño de GL-17 (M414). Conformidad de Pablo con el borrador de GL-17 y aprobación de P-54 y P-55, con la tarea 0.3 completa. P-55 mejora la señal visual de «Registrar la primera», pero no elimina que un toque fuera del botón pueda abrir la ficha. El listado que empieza bajo en móvil y el quiebre de la cabecera quedan fuera de GL-17. Implementación sin autorizar, con la 0.4 abierta (M415). Implementación local de GL-17, grupos 1 a 3, autorizada en la 0.4: pruebas vistas fallar y después en verde, vista y estilos del listado, `bin/ci` en código 0 con 471 ejemplos y `openspec validate --all --strict` en 22 de 22; sin commit, con la conformidad visual de Pablo (3.2) abierta (M417). Conformidad visual de Pablo sobre las 14 capturas de M417 y tarea 3.2 completa; grupos 0 a 3 completos y falta publicar y archivar (M420). Commit local del paquete de GL-17, sin push y sin la entrada de M403 (M423). Publicado `1c2f513` con push fast-forward y la cuenta `pablo-wpify`; CI [45026017961](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/45026017961) en verde (scan_ruby, scan_js, lint y test, con 471 ejemplos y 0 fallas); falta archivar (M424). Archivo local en `openspec/changes/archive/2026-11-22-gl-17-presentacion-listado-personas`, con el delta aplicado a `people-browsing`, las tareas 4.1 y 4.2 completas y `openspec validate --all --strict` en 21 de 21; sin commit (M425). Commit local del archivo y de los documentos de cierre, sin push y sin la entrada de M403 (M426). Publicado `dfb9c1e` con push fast-forward y la cuenta `pablo-wpify`; CI [45028008695](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/45028008695) en verde (scan_ruby, scan_js, lint y test, con 471 ejemplos y 0 fallas) (M427) | [Revisión de UI](docs/prompts/revision-ui-entrega-final/README.md) |
| GL-04. Administración de personas y asignaciones (T1.2 y T1.3) | M429 a M502 | relevamiento de solo lectura de lo que puede hacer una administradora (M428, sin registro). Borrador SDD de GL-04 con su ID reservado, limitado a T1.3: ticket, cambio `gl-04-administracion-personas-asignaciones` con la capability nueva `people-administration` y deltas de `authorization`, `people`, `assignments` y `people-browsing`, y P-56 a P-63 propuestas. Pablo eligió crear los documentos con el ID reservado y seguir D1 y PP-8 para la vista de administración. Revisión de P-56 a P-63 contra el código y el esquema: separación de permisos explícita, reglas de persona inactiva, fechas de fin, índice de duplicados verificado y errores con 422; delta `people-administration` ajustado; autoasignación, asignar a persona inactiva y terminar dos veces quedan pendientes de Pablo (M430). Borrador SDD de T1.2, invitaciones y alta de cuentas de líderes, en el cambio `gl-04-invitaciones-cuentas`, con P-64 a P-73 propuestas; Pablo eligió dejar fuera la cuenta de la persona acompañada (D4) (M431). Pablo aprobó P-64 a P-69, P-71 y P-73 de T1.2, con T1.2 antes que T1.3 y sin desplegar en producción hasta resolver ADR-8; P-70 y P-72 siguen pendientes (M432). Pablo confirmó el rol de P-64 y aprobó P-70, con condiciones y el bloqueo de producción por los logs del proxy de Render, y P-72; la tarea 0.3 de T1.2 queda completa (M433). Retirar un dominio revoca para siempre sus invitaciones pendientes, con un mecanismo durable en la base y pasos operativos para los retiros no observados (M434). Análisis de la lista vacía, sin ediciones (M435). Estados de la configuración de dominios: lista válida, `ninguno` para el retiro intencional de todos y configuración inválida que bloquea sin revocar (M436). Matriz (M437), dictamen (M438) y presentación breve (M439) de P-56 a P-63, sin ediciones. Pablo decidió P-56 a P-63 de T1.3: P-56 con el enlace a «Cuentas» en T1.2 y «Personas» con navegación interna en T1.3; P-58 B+C (sin autoasignación y con registro de quién asigna) y quien invitó una cuenta no la asigna, con el requisito de atribución de invitaciones agregado a T1.2, sin evitar otra cuenta ni el acuerdo entre dos personas; P-59 y P-60, A; P-57 y P-61 a P-63, aprobadas. Quedó abierto cómo cuentan el reenvío y la corrección del correo (M440). Pablo eligió R3: no asigna quien emitió la invitación original ni quien corrigió el correo, y quien solo reenvió sí; la tarea 0.3 de T1.3 queda completa (M441). Pablo autorizó implementar T1.2: implementada en local con pruebas primero, producción bloqueada por configuración (ADR-8 y proxy de Render), desvío en la validación de P-73 y `bin/ci` en código 1 por dos causas ajenas (avisos de puma 8.0.3 y pruebas de sistema con Chrome 158); sin commit (M442). P-73 corregido: una asignación nueva exige una cuenta activa, y GL-08 crea la asignación de su cuenta desactivada antes de desactivarla, con un delta de `development-sample-data`; puma 8.0.3 a 8.0.4 por GHSA-4v6q-hvv7-49h9 y GHSA-rhww-p99c-hgj9; ajuste de pruebas para el origen «*» que Chrome 158 rechaza en `ChromeDriver#reset!` de Capybara 3.40.0; `bin/ci` en código 0, con 562 ejemplos; sin commit (M443). Pablo aprobó el conflicto de GL-08 para la cuenta desactivada sin su asignación; servidor local reiniciado con puma 8.0.4; capturas de la tarea 3.2 de T1.2 preparadas, pendientes de su conformidad; las capturas mostraron tres defectos de M442, corregidos con pruebas primero: Turbo no mostraba la confirmación, el contraste de la acción principal y la cabecera de una administradora a 375 px; `bin/ci` en código 0, con 568 ejemplos (M444). Conformidad visual de Pablo sobre las 12 capturas, con el correo sin estilos propios aceptado como no bloqueante; tarea 3.2 de T1.2 completa (M445). Commit local de T1.2 autorizado y detenido antes del stage: el plan, `prompts.md`, el ticket, el índice de GL-04 y los registros M440 y M441 mezclan T1.2 y T1.3 sin poder separarse sin redactar texto nuevo (M446). Con la opción B, commit local solo de T1.2, con versiones redactadas del plan, el ticket y los índices (M447). Auditoría de solo lectura (M448), propuesta y diff del amend (M449 y M450), amend con M447 y sus índices que dejó `5ff4380` (M451), y push fast-forward con el CI [46270637774](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46270637774) en verde, con 568 ejemplos (M452). Registros y tarea 4.1 de T1.2 completa (M453). Archivo local en `openspec/changes/archive/2026-11-29-gl-04-invitaciones-cuentas`, con la spec nueva `account-invitations` y los deltas aplicados; tarea 4.2 completa y producción (4.3 y 4.4) pendiente; sin commit (M454). Commit local del archivo, solo de T1.2, con versiones redactadas del plan, el ticket y los índices; sin push (M455). Push fast-forward de `4cad893` con el CI [46278607769](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46278607769) en verde, con 568 ejemplos (M456). Registro y evidencia del push, sin commit (M457). Candidato de commit del registro, con la opción B (M458), revisión del diff de `prompts.md` (M459), commit local `d5e2f1d` (M460) y push fast-forward con el CI [46327206154](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46327206154) en verde, con 568 ejemplos (M461). Registro de M458 a M461, con la referencia a M462 corregida y el ajuste de M458, en un candidato revisado (M462 a M468) y el commit `98e271b` (M469); su CI [46400665062](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46400665062) falló solo en scan_ruby por GHSA-pf93-24xc-xgxc en `websocket-driver` 0.8.2, un aviso publicado ese día (M470). Corrección en `Gemfile.lock`, con `websocket-driver` 0.9.1 y `websocket-extensions` 0.2.0, `bin/ci` en código 0 y commit `68f0ac1` (M471 a M475), publicado con el CI [46404392451](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46404392451) en verde, con 568 ejemplos (M476). Registro de M462 a M476 (M477), commit `83ec26b` (M478) y push fast-forward con el CI [46412578112](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46412578112) en verde, con 568 ejemplos (M479). Registro de M477 a M479 (M480), validación de OpenSpec (M481), commit `68f6716` (M482) y push fast-forward con el CI [46418350222](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46418350222) en verde, con 568 ejemplos (M483). El mismo pedido de push, repetido, no se ejecutó porque la rama ya estaba sincronizada (M484). Registro de M480 a M484 con la numeración por posición, después de detener el pedido de usar M480 para el push (M485 y M486), el diff en Descargas (M487), un mensaje de commit sin autorización explícita, no ejecutado (M488), commit `498f50c` (M489) y push fast-forward con el CI [46488327322](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46488327322) en verde, con 568 ejemplos (M490). Registro de M485 a M490 (M491; M492 lo repitió y no se rehízo), commit `be1fad8` (M493) y push fast-forward (M494). El intento 1 del CI [46494435898](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46494435898) falló en test por una prueba de sistema intermitente; el intento 2, iniciado a las 19:25:53 por el asistente de la conversación de acompañamiento (ChatGPT) mediante su integración de GitHub, terminó en verde, con 568 ejemplos. La elección de reintentar (M495) llegó después, y el `gh run rerun` que corrió Claude Code no lanzó otra ejecución. Pedidos con la atribución del intento 2 a Claude Code, detenidos sin ediciones porque la transcripción no lo muestra (M496, M497 y M499); candidato de M491 a M495 (M498), con la atribución al asistente de la conversación de acompañamiento (ChatGPT) elegida por Pablo (M500); commit `e8b272e` (M501) y push fast-forward con el CI [46532779595](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46532779595) en verde al primer intento, con 568 ejemplos (M502). **Estado vigente:** después de M502, T1.3 se aprobó, se publicó en `32a48fe` (CI [46890045293](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46890045293)) y se archivó en `4fb3dfe` (CI [46939878402](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46939878402)), en pedidos anteriores a M540 todavía sin registro propio. T1.2 sigue sin despliegue en producción (tareas 4.3 y 4.4), bloqueada por ADR-8, P-70 y P-71 | [GL-04](docs/prompts/GL-04/README.md) |
| GL-11. Comprobación manual y archivo | M540 a M572 | plan actualizado con la publicación y el archivo de GL-04 T1.3; dependencias de la tarea 3.3 cumplidas para la comprobación local (T1.2 sin despliegue en producción por ADR-8); CA7 y la tarea 3.3 aclarados respecto del diseño vigente de GL-13 y GL-15; entorno local preparado con datos ficticios para la comprobación de Pablo; sin commit (M540). Comprobación manual en local con Chrome 158.0.8127.36 y datos ficticios: login a 1280 y 375 px con foco visible, un intento fallido con aviso genérico y la captura rápida y la edición sin regresiones atribuibles a GL-11; M541 a M557 sin registro propio. Veredicto de Pablo: conforme, con el ancho del aviso aceptado; tarea 3.3 completa, sin commit (M558). Revisión de solo lectura de las tareas 4.1, 4.2 y 4.4, sin registro propio (M559). Tarea 4.1 cerrada como supersedida, no ejecutada según el criterio original, con el push directo de M242 registrado como no autorizado y sin aceptarlo retroactivamente; 4.2, no aplica (no hubo PR ni merge); archivo (4.4) pendiente; sin commit (M560). Estados de GL-11 actualizados en el diseño, la propuesta, el ticket y el plan; cambio archivado en `openspec/changes/archive/2026-12-03-gl-11-presentacion-inicio-sesion/` con la spec nueva `sign-in-presentation` y su Purpose definitivo; tarea 4.4 completa; `openspec validate --all --strict` en 23 de 23; sin commit (M561). Material de revisión del cierre en `~/Descargas`, fuera del repositorio, en solo lectura (M562; M563, reenvío idéntico, y M564, pregunta; sin registro propio). Viñeta de M243 del ticket aclarada como estado histórico; sin commit (M565). Stage selectivo y su revisión (M566 y M567), commit local `259e6bd` (M568), intento de push hacia `origin` detenido porque ese remoto tiene el push desactivado (M569), push fast-forward a `growth-log-publico` con `pablo-wpify` (M570) y consulta del CI [47123307431](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47123307431), en verde al primer intento (M571); sin registro propio. Registro de la publicación; GL-11 cerrado (M572, reformulado en la posición M573) | [GL-11](docs/prompts/GL-11/README.md) |
| Mantenimiento de seguridad de dependencias | M582 a M587 y M700 a M708 | el CI [47545734639](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47545734639) sobre `0b4f40d` falló solo en `scan_ruby` por tres avisos de Rack 3.2.8 (M582). `Gemfile.lock` con Rack 3.2.9 y nada más, `bin/bundler-audit update` y `bin/ci` en código 0 con 642 ejemplos (M583; M584, reenvío idéntico). Commit `f49a166` (M585) y push fast-forward con `pablo-wpify`; CI [47549586129](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47549586129) en verde al primer intento (M586). Registro del mantenimiento, separado de GL-17 y de M427; sin commit (M587). El CI [47826075894](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47826075894) sobre `0b6f1c5`, de GL-21, falló solo en `scan_ruby` por CVE-2026-144293 y CVE-2026-144294 (alta) de `websocket-driver` 0.9.1, visto en M699, de GL-21, y leído en el registro de `scan_ruby` (M700). `Gemfile.lock` con `websocket-driver` 0.9.2 y nada más, checksum igual al de RubyGems, `bin/bundler-audit` sin vulnerabilidades y `bin/ci` en código 0 con 704 ejemplos (M701 y M702). Registro del mantenimiento, separado de GL-21 (M703). Stage (M704), commit `9b3515b` (M705), push fast-forward con `pablo-wpify` (M706) y CI [47832866858](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47832866858) en verde al primer intento (M707 y M708); sin registro propio. Estado actualizado en M709, registrado en GL-21 | [Mantenimiento de dependencias](docs/prompts/mantenimiento-dependencias/README.md) |
| GL-18. Baja y reactivación de personas | M603 a M627 | borrador SDD de T7.1 con P-74 a P-78 propuestas (M603); decisiones de Pablo y spec sin condiciones, con el requisito dividido por la validación estricta (M604); GL-18 en el plan y dependencias alineadas, con T1.3 como única dependencia (M605 a M607); implementación con pruebas primero, rutas `PATCH` de baja y reactivación, confirmación solo para la baja y `bin/ci` en código 0 con 662 ejemplos (M608); capturas en una base descartable, ya eliminada, y conformidad visual de Pablo con observaciones menores (M609 y M610); validación registrada (M611); candidato de commit, sin commit (M612). Estados vigentes corregidos (M613 y M614), commit `935b5e9` (M615), push fast-forward con `pablo-wpify` (M617) y CI [47661073034](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47661073034) en verde (M618); M616 reenviaba un informe; sin registro propio. Tareas 4.1 y 4.2 cerradas y cambio archivado en `openspec/changes/archive/2026-12-06-gl-18-baja-reactivacion-personas/`, con el delta aplicado a `people-administration`; sin commit (M619). `Purpose` de `people-administration` con la baja y la reactivación, sin eliminar a la persona, sus asignaciones ni sus entradas; `openspec validate --all --strict` en 23 de 23 (M620, registrado en M621). Commit del cierre `2434dcc` (M622) y push fast-forward (M623); su CI [47663926737](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47663926737) falló en el intento 1 solo en `test`, por una falla intermitente de Selenium en una prueba de T1.3 (M624), y pasó en el intento 2, al reintentar solo ese job (M625 y M626); sin registro propio. Seguimiento registrado, sin commit (M627). M601 y M602, antecedentes de solo lectura, sin registro propio | [GL-18](docs/prompts/GL-18/README.md) |
| GL-19. Compartir y revocar una entrada lista | M632 a M665 | borrador SDD del primer incremento de I4 con el ID GL-19 verificado y P-79 a P-86 propuestas (M632); decisiones de Pablo y P-87 para varias comparticiones por entrada (M633); deltas de coherencia de `feedback-summary`, `feedback-capture` y `people-browsing` (M634) y diferencia entre entradas visibles y propias, con «Registrar la primera» solo según las propias (M635); GL-19 en el plan y estados alineados (M636 y M637); implementación con pruebas primero, comparticiones ligadas a la asignación del destinatario y `bin/ci` en código 0 con 699 ejemplos (M638); capturas en una base descartable, ya eliminada, y conformidad visual de Pablo con observaciones menores (M639 y M640); estados vigentes actualizados (M641 y M642); registro de los pedidos (M643). «Open Questions» del diseño corregido (M644), stage (M645), commit `46e0ff4` (M646), push fast-forward con `pablo-wpify` (M647) y CI [47676809546](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47676809546) en verde al primer intento (M648); sin registro propio. Tarea 4.1 registrada, sin commit (M649). Tarea 4.2 cerrada y cambio archivado en `openspec/changes/archive/2026-12-06-gl-19-compartir-revocar-entradas/`, con la spec nueva `entry-sharing` y los deltas de `authorization`, `feedback-capture`, `feedback-summary`, `people-browsing` y `visual-language` aplicados; sin commit (M650). `Purpose` de `feedback-summary` (entradas propias y compartidas vigentes visibles para la cuenta) y `feedback-capture` (lectura de solo lectura de las compartidas recibidas), sin cambiar requisitos (M651). Stage (M652), commit del cierre `88aecf7` (M653) y push fast-forward (M654); su CI [47679090270](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47679090270) falló en el intento 1 solo en `test`, por una falla intermitente de Selenium en una prueba de T1.3 (M655 y M656), y pasó en el intento 2, al reintentar solo ese job (M657 a M659); sin registro propio. Seguimiento registrado (M660). Stage (M661), commit `bf109b0` (M662), push fast-forward (M663) y CI [47706478202](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47706478202) en verde al primer intento (M664); sin registro propio. Resultado registrado, sin commit (M665) | [GL-19](docs/prompts/GL-19/README.md) |
| Mantenimiento de pruebas | M672 a M681, M842 a M844 y M848 | estabilización de `spec/system/people_administration_spec.rb[1:4]`, de T1.3 de GL-04, que fallaba de forma intermitente en el CI por una carrera de Selenium durante navegaciones completas por formularios con Turbo desactivado: después de cada envío sin Turbo, la prueba espera con XPath y `visible: :all` algo que solo tiene el documento nuevo; solo cambia el spec, sin cambios en la aplicación. Antes, 8 fallas en 80 corridas; después, 180 de 180 a 375 px, 30 de 30 a 1280 px, 10 de 10 del archivo completo y `bin/ci` con 699 ejemplos y 0 fallos (M672). M673 y M674, sin registro propio. Documentado como GL-20 (M675). Stage (M676), commit `5b7f40e` (M677), push fast-forward con `pablo-wpify` (M678) y CI [47715080380](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47715080380) en verde al primer intento (M679 y M680, con el mismo texto); sin registro propio. Publicación registrada, sin commit: primera corrida remota con el ajuste; la evidencia de estabilidad sigue siendo la local (M681). Estabilización del ejemplo «muestra la confirmación, invita y vuelve al listado» de `spec/system/account_invitations_spec.rb`, de T1.2 de GL-04, con el patrón de GL-20, documentada como GL-27 sin OpenSpec ni plan: 4 de 80 corridas con fallas antes y 200 de 200 en verde después, en local; «Corregir los datos», con la misma carrera, queda pendiente (M842, registrado en el mismo paso); publicado en `65d59e5` (M843), con el CI [48293159307](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48293159307) en `success` al primer intento y 793 ejemplos (M844; M845 y M846, reenvíos idénticos, sin registro), primera corrida remota con el ajuste; registrado en M848. Ampliación a «Corregir los datos» (2 corridas con fallas de 80 antes) y a «corrige el correo de una cuenta invitada» (sin fallas en 160 corridas antes; ajuste preventivo), con el mismo patrón: 200 de 200 corridas de los dos ejemplos y 20 de 20 del archivo completo; pedida y aprobada en M859 y M860, registrados en GL-29; publicada en `643b6a1` (M861) con el CI [48369908997](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369908997) en `success` al primer intento y 818 ejemplos (M863 y M864, registrados en GL-29) | [Mantenimiento de pruebas](docs/prompts/mantenimiento-pruebas/README.md) |
| GL-21. Encabezado y jerarquía del inicio de sesión | M688, M689 y M691 a M694, y M709 a M711 | antecedente de solo lectura: revisión del plan y de GL-11 (M687, sin registro). Límite de P-40 detectado y decisiones de Pablo como respuestas de opción: dentro de P-40, el nombre de la aplicación y un texto breve de privacidad, y SDD sin esperar otra aprobación; ticket, cambio `gl-21-encabezado-inicio-sesion` con el delta de `sign-in-presentation`, pruebas primero e implementación; el texto pasó a «Feedback privado para líderes.» porque «registr» choca con `sessions_spec`; `bin/ci` con 704 ejemplos (M688). Orden del encabezado corregido: nombre, texto y título (M689). Pregunta por las capturas (M690, sin registro). Captura inicial sin foco explicada por Chrome sin interfaz, con el script de capturas ajustado y sin cambios en la página (M691). Conformidad visual de Pablo, con una observación menor no bloqueante (M692 y M693). GL-21 en el plan, fila 9, y este registro (M694). Commit `0b6f1c5`, publicado; su CI falló solo en `scan_ruby` por avisos nuevos de `websocket-driver` (M695 a M700, sin registro propio). Tarea 4.1 registrada con el CI [47832866858](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47832866858) sobre `9b3515b`, que incluye GL-21 y la actualización a 0.9.2, en verde; estado del mantenimiento actualizado (M709). Tarea 4.2 cerrada y cambio archivado en `openspec/changes/archive/2026-12-07-gl-21-encabezado-inicio-sesion/`, con el delta aplicado a `sign-in-presentation`; sin commit ni deploy (M710). `Purpose` de `sign-in-presentation` con el encabezado y el bloque alineado, sin cambiar requisitos (M711) | [GL-21](docs/prompts/GL-21/README.md) |
| GL-22. Correo de invitaciones en producción | M717, M719 a M721, M723 a M735, M737 a M759, M761 a M764 y M766 a M769 y M771 a M776 | antecedente de solo lectura: revisión de lo que bloqueaba las invitaciones (M716, sin registro). SMTP de Google Workspace, host del servicio y tarea `growth_log:correo:estado`, con pruebas primero y `bin/ci` con 716 ejemplos; detenido por credenciales, dominios de P-67 y logs de P-70 (M717; M718, reenvío idéntico, sin registro). Cambio a la API de Gmail con OAuth 2.0 y solo `gmail.send`, sin SMTP ni contraseñas; dominios `wpify.app` y `lidr.co`; HTTPS con `RENDER_EXTERNAL_HOSTNAME`; tarea `growth_log:correo:oauth` y procedimiento en Google Cloud, Workspace y Render (M719). Verificación local: 20 ejemplos de GL-22 en verde, `zeitwerk:check` en verde y `bin/ci` en código 0 con 724 ejemplos en la segunda corrida, tras un fallo intermitente ajeno en la primera (M720). Tareas 1.5 y 3.1 registradas (M721). Stage (M722, sin registro). Registro de los pedidos (M723). GL-22 en el plan de la entrega final, fila 10 (tarea 0.5, M724). Estado de Render en el plan: según Pablo, variables OAuth, remitente y dominios guardados con «Save only», pendientes de aplicarse en un despliegue posterior y de validarse desde el servicio (M725). El mismo estado en las tareas 3.2 y 3.3, que siguen abiertas, y en el diseño (M726). Código de invitación fuera de la URL, con enlace genérico y código manual por POST, y `bin/ci` con 734 ejemplos (M727, registrado después con la autorización de M729). Ese flujo, aceptado solo para GL-22 como alternativa a la revisión de los logs del proxy de P-70, sin inspeccionarlos (M728), y el delta de OpenSpec alineado con esa decisión, con un requisito aparte, más el registro de M727 (M729, registrado en M730). Registro de M729 (M730). Revisión de los cambios unstaged, sin editar (M731), y stage de los 52 archivos revisados (M732); M730 a M732 registrados y stageados (M733, registrado y stageado en M734; M734, registrado en M735, y M735, registrado en M746). Ubicación del checkout (M737; M736, un punto sin pedido, sin registro). Commit `d1206a4` (M738), push (M739) y CI remoto en verde con 734 ejemplos (M740 y M741). Despliegue en Render detenido por falta de acceso (M742). Tareas de correo revisadas y ejecutadas en local por Pablo con valores sin eco, en código 0 según Pablo (M743 y M744). `delivery_ready` en `true` preparado solo en local, con `bin/ci` en código 0 (M745). Plan actualizado y registro de M735 y M737 a M745 (M746). Resultado local de `growth_log:correo:estado` en el diseño y las tareas 3.2 y 3.3, que siguen abiertas: las dos tareas de correo se ejecutaron en local, no desde Render (M747). M746 y M747, registrados en M748. Stage del candidato detenido por la diferencia entre 15 y 14 archivos modificados (M749) y stage de las 26 rutas (M750). M748 y M749, registrados en M751. Commit detenido por el SHA del stage (M752) y commit `d7a0590` (M753), publicado con el CI en verde, 734 ejemplos (M754 y M755). Acceso de administrador sin Shell y script local para crearlo contra la base externa, copiado y corregido (M756 a M759; M760, una confirmación, sin registro). Corrección del 422 al aceptar invitaciones por `Origin: null`, con `Referrer-Policy: same-origin` y `bin/ci` con 741 ejemplos (M761); commit detenido por una línea en blanco final (M762) y commit `a721699` (M763), publicado con el CI en verde, 741 ejemplos (M764 y M766; M765, reenvío idéntico, sin registro). Documentación cerrada con lo informado por Pablo: deploy fallido por la tarea demo, `GROWTH_LOG_DEMO_INSTANCE` quitada, deploy exitoso y cuenta invitada activada (M767). M750 a M767, registrados en M768. Stage documental (M769; M770, copia pegada del informe del asistente, sin registro). Cierre sin Shell por decisión de Pablo: 3.2 y 3.3 cerradas con alcance reducido, solo `wpify.app` probado en producción, `lidr.co` en seguimiento y tareas de correo no ejecutadas desde Render; archivo intentado y revertido en ese paso por tres requisitos del delta de más de 500 caracteres (M771, registrado en el mismo paso). Requisitos acortados, con el detalle en escenarios, y GL-22 archivado con la validación estricta en 24 de 24 (M772). M768, M769 y M772, registrados en M773, con el Purpose de `account-invitations` actualizado como en M711. Commit documental `f6577d7` (M774); M773, registrado en M775. Direcciones del remitente, del destinatario y la reservada para la prueba, omitidas Commit `f6577d7` (M774); M773 registrado y publicado con `278f000`, CI en ejecución (M775) y luego en `success` con 741 ejemplos (M776; M777, reenvío con una copia del informe del asistente, sin registro); M774 a M776, registrados en M789 | [GL-22](docs/prompts/GL-22/README.md) |
| GL-23. Nombres de los otros líderes en la ficha (T4.2) | M779 a M782 y M785 a M792 | T4.2 del Anexo G (1.18, PT-12): borrador SDD con el ticket y el cambio `gl-23-otros-lideres-ficha`, con deltas de `people-browsing` y `entry-sharing` que reemplazan la primera parte de P-85; pruebas primero y línea «Otros líderes: …» en la ficha, con `bin/ci` en código 0 y 746 ejemplos (M779). Captura real de la ficha en Chrome sin interfaz, con datos ficticios, fuera del repositorio (M780). P-88 a P-91 aprobadas y conformidad visual sobre esa captura (M781, registrado en el mismo paso). Stage detenido porque el plan mezclaba M778 (M782); stage de las 17 rutas (M785), commit `6898279` (M786), push `278f000..6898279` (M787) y CI en `success` con 746 ejemplos (M788); tarea 4.1 cerrada con ese resultado, informado por Pablo (M789, registrado en el mismo paso). Sin despliegue para esta entrega, por decisión de Pablo, y cambio archivado (M790, registrado en el mismo paso). Cierre documental publicado en `d695c3f` (M791) con el CI en `success`, 746 ejemplos (M792); M791 y M792, registrados en M793 | [GL-23](docs/prompts/GL-23/README.md) |
| Estado de la entrega final | M778, M783, M784 y M793 a M796 | plan de la entrega final con la fecha de entrega decidida por Pablo, la demo con `a721699`, lo que falta para presentar, los despliegues informados de GL-04, GL-18 y GL-21 y el MVP diferido vigente (M778); esos cambios separados en el stage con un parche parcial (M783) y commiteados solos en `1a77aab` (M784), publicado con GL-23; registrados en M789. Registros pendientes publicados en `8dbf852` (M793), con el CI en ejecución (M794) y luego en `success`, 746 ejemplos (M795); M793 a M795, registrados y publicados en `8f96413` (M796, registrado en M798) | [Estado de la entrega final](docs/prompts/estado-entrega-final/README.md) |
| GL-24. Autor sin asignación (I5) | M797 a M802, M806 a M808, M810, M814 y M815 | I5 del Anexo G (T5.1, PT-11): ambigüedad de ubicación y alcance detenida y resuelta por Pablo (P-92 a P-94); ticket y cambio `gl-24-autor-sin-asignacion`, con un requisito nuevo en `people-browsing` y el detalle sin acceso a la ficha ajustado en `feedback-capture`; pruebas primero y sección «Entradas sobre personas que ya no acompañás» en «Personas», con `bin/ci` en código 0 y 753 ejemplos; registrado en el mismo paso (M797). Captura real de la sección fuera del repositorio (M798) y conformidad visual de Pablo, sin revisión en móvil (M799, registrado en el mismo paso). Commit `355ed01` (M800), push (M801) y CI en `success` con 753 ejemplos (M802; M803 a M805, reenvíos idénticos, sin registro); sin despliegue para esta entrega, por decisión de Pablo, y cambio archivado (M806); M800 a M802, registrados en M806, que publicó el cierre en `2944f8c`; CI en ejecución (M807 y M808) y luego en `success` con 753 ejemplos (M809, reenvío idéntico de M808, sin registro); M806 a M808, registrados y publicados en `d42c0f4` (M810), con el CI en `success`, 753 ejemplos (M811 a M813, repeticiones de M808, sin registro); M810, registrado y publicado en `e7f8e73` (M814), con el CI en ejecución (M815 y M816, repetición de M808, sin registro); M814 y M815, registrados en M819 | [GL-24](docs/prompts/GL-24/README.md) |
| GL-25. Feed y filtros (I6) | M817 a M823, M825 a M827 y M833 | I6 del Anexo G (T6.1 y T6.2): una sola consulta antes de editar y decisiones de Pablo (P-95 a P-97); ticket y cambio `gl-25-feed-y-filtros`, con la capability nueva `feedback-feed` y cambios en `people-browsing` y `visual-language`; pruebas primero, feed «Feedback» con filtros sin recargar y paginación, filtros de la ficha y cabecera con «Feedback», con `bin/ci` en código 0 y 773 ejemplos; capturas reales fuera del repositorio; registrado en el mismo paso (M817). Ubicación de las capturas (M818) y conformidad visual de Pablo a 1280 px, sin revisión en móvil (M819, registrado en el mismo paso). Commit `5adb46f` (M820), push (M821) y CI en `success` con 773 ejemplos (M822); sin despliegue para esta entrega, por decisión de Pablo, y cambio archivado (M823); M820 a M822, registrados y publicados en `9218668` (M823), con el CI en `success`, 773 ejemplos, según Pablo (M824, repetición de M822, sin registro); M823, registrado en M825; M825, registrado y publicado en `b1b2e6a` (M826), con el CI en ejecución (M827) y luego en `success`, 773 ejemplos, según Pablo (M833); M826, M827 y M833, registrados en M834 | [GL-25](docs/prompts/GL-25/README.md) |
| GL-26. Ciclo de vida de cuentas (I7: T7.2 a T7.4) | M828 a M831 y M834 a M838 | T7.2 a T7.4 del Anexo G (1.11, 1.12, 1.21, 5.11; PT-5, PT-6 y PT-9): una sola consulta antes de editar, con la decisión bloqueante del Anexo G sobre el rol, y decisiones de Pablo (P-98 a P-101); ticket y cambio `gl-26-ciclo-de-vida-cuentas`, con la capability nueva `account-lifecycle`; pruebas primero, desactivación y cambio de rol con confirmación en el listado de cuentas y bloqueo de la última administradora, con `bin/ci` en código 0 y 793 ejemplos; captura real fuera del repositorio; registrado en el mismo paso (M828). Conformidad visual de Pablo a 1280 px, sin revisión en móvil (M829, registrado en el mismo paso). Commit `71f9876` y push (M830); CI en ejecución (M831) y luego en `success` con 793 ejemplos (M832, reenvío idéntico, sin registro); sin despliegue en esta entrega, por decisión de Pablo, y cambio archivado (M834, registrado en el mismo paso). CI del commit documental `234a357`: intento 1 en `failure` por 1 fallo intermitente en `account_invitations_spec.rb[1:2]` (M835 y M836), reintento solo de `test` (M837) e intento 2 en `success` con 793 ejemplos (M838; M839 a M841, reenvíos idénticos, sin registro); CI de `cd9bdf3` (GL-25) en `success` (M835); M835 a M838, registrados en M842 | [GL-26](docs/prompts/GL-26/README.md) |
| GL-28. Revocación administrativa (I8: T8.1) | M847 y M849 a M854 | análisis de I8 antes de implementar, sin cambios (M847); T8.1 del Anexo G (1.13; PT-1 y PT-10) con P-102 a P-109 aprobadas por Pablo, documentación SDD e implementación en el mismo paso; `bin/ci` en código 0 con 818 ejemplos; capturas en `~/Descargas` (M849, registrado en el mismo paso junto con M847); conformidad visual de Pablo a 1280 y 375 px y del motivo vacío a 375 px, sin otros tamaños (M850, registrado en el mismo paso); publicado en `a6cb857` (M851), con el CI [48298996951](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48298996951) en `success` al primer intento y 818 ejemplos (M852; M853, reenvío idéntico, sin registro); despliegue diferido al despliegue final conjunto y cambio archivado (M854, registrado en el mismo paso). CI del cierre `75d7255` en `success` al primer intento, con 818 ejemplos ([48302832048](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48302832048)), consultado en M866, registrado en GL-29 | [GL-28](docs/prompts/GL-28/README.md) |
| GL-29. Restauración probada y errores sin feedback (I9: T9.3 y T9.4) | M855 a M861, M863, M865 a M868 y M870 a M874 | análisis de I9 antes de implementar, sin cambios, con la filtración de la fila rechazada en el log del error 500 comprobada en local con datos ficticios (M855). Respaldo manual de la base de Render preparado y corregido fuera del repositorio, sin que el asistente se conectara a Render ni viera la salida real (M856 a M858): la primera verificación falló por `pg_attver` en una base 18.6 y la base descartable pasó a 18.7. Plan con cuatro decisiones, sin edición (M859), aprobadas por Pablo como P-110 a P-113 (M860). T9.3 cumplida con alcance acotado según la verificación offline informada por Pablo: inventario del dump comparado con la base restaurada, sin comparar cada valor con producción; el respaldo no se copia al repositorio. T9.4 con un middleware que registra los errores de base de datos sin el mensaje ni la causa original, con pruebas primero; `bin/ci` en código 0 con 821 ejemplos y `openspec validate --all --strict` en 27 de 27; sin commit (M860, registrado en el mismo paso junto con M855 a M859). Dos commits separados: GL-27 en `643b6a1` y GL-29 en `4ecc443`, publicados con `pablo-wpify` (M861; M862, reenvío idéntico, sin registro); CI [48369908997](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369908997) y [48369969807](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369969807) en `success` al primer intento, con 818 y 821 ejemplos (M863; M864, reenvío idéntico, sin registro). Resultados informados por Pablo, registrados en el mismo paso (M865). CI de `75d7255`, cierre de GL-28, en `success` con 818 ejemplos ([48302832048](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48302832048)); despliegue de GL-29 diferido al despliegue final conjunto y cambio archivado en `openspec/changes/archive/2026-12-09-gl-29-respaldo-y-errores/`, con la spec nueva `error-logging` y su `Purpose` escrito; `openspec validate --all --strict` en 27 de 27 (M866, registrado en el mismo paso). Cierre documental publicado en `b63cf04` con `pablo-wpify` (M867); su CI [48374399669](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48374399669) seguía en curso, con `test` pendiente (M868, registrado en el mismo paso junto con M867), y terminó en `success` al primer intento, con los cuatro jobs en success y 821 ejemplos (M869, reenvío idéntico, sin registro propio, anotado en M868); confirmado en una consulta más del intento 1 (M870, registrado en el mismo paso). Registros publicados en `30324b6` (M871), con el CI [48375721442](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48375721442) en `success` al primer intento y 821 ejemplos (M872, registrado en el mismo paso junto con M871). Registros publicados en `c48861e` (M873), con el CI [48376579013](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48376579013) en `success` al primer intento y 821 ejemplos (M874); los dos, registrados en M876, de GL-30. Publicados en `59e7b3a` (M877), con el CI [48388933963](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48388933963) en `success` al primer intento y 821 ejemplos (M878, registrado en GL-30) | [GL-29](docs/prompts/GL-29/README.md) |
| GL-30. Dominios de invitación explícitos | M875 a M879 | pedido de sumar `auntap.com` y `gmail.com`; el asistente comprobó que la lista es configuración (`GROWTH_LOG_INVITATION_DOMAINS`) y señaló antes de editar el conflicto de `gmail.com` con P-67 (M875). P-114 aprobada, que ajusta P-67: cualquier dominio nombrado, también proveedores públicos; ticket y cambio `gl-30-dominios-invitacion`, con el requisito renombrado a «Dominios permitidos» y un escenario nuevo; pruebas de los dos dominios y del rechazo de `otro.test`, `mail.gmail.com` y `gmail.co`, sin cambios de código; valor previsto para producción, `wpify.app,lidr.co,auntap.com,gmail.com`, pendiente de que Pablo lo aplique en Render; `bin/ci` en código 0 con 827 ejemplos y `openspec validate --all --strict` en 28 de 28; sin commit (M876, registrado en el mismo paso junto con M875). Publicado en `6ceefd7`, en un commit separado del de GL-29 (M877), con el CI [48388980124](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48388980124) en `success` al primer intento y 827 ejemplos (M878); resultado informado por Pablo, despliegue diferido al despliegue final conjunto sin la variable de producción aplicada y cambio archivado en `openspec/changes/archive/2026-12-09-gl-30-dominios-invitacion/`, con `openspec validate --all --strict` en 27 de 27 (M879, registrado en el mismo paso junto con M877 y M878) | [GL-30](docs/prompts/GL-30/README.md) |
| GL-31. `addressable` 2.10.0 por avisos de seguridad | M913, M914, M918, M920, M922, M923, M928, M929 y M932 | mantenimiento de seguridad después de que los CI de `0e6667c` y `ac17049` fallaran solo en `scan_ruby` por 14 avisos contra `addressable` 2.9.2 (M912, sin registro): ticket, cambio `gl-31-addressable-2-10-0` con `skip_specs: true` y actualización solo en `Gemfile.lock`, con `bin/ci` en verde (827 ejemplos) (M913). Commit `c63903d` publicado con push fast-forward y la cuenta `pablo-wpify` (M914); CI [48441144115](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48441144115) en verde al primer intento, con 827 ejemplos (M915 y M916, sin registro). Registro del CI y archivo en `openspec/changes/archive/2026-12-09-gl-31-addressable-2-10-0` (M918). Numeración corregida con la opción A de M366 (antes M928, M929 y M933) y commit documental del cierre `130c25e` publicado (M920); CI [48443093314](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48443093314) en verde, con 827 ejemplos (M921, sin registro), registrado en M922; commit documental de ese registro, `9b2a72d`, publicado (M923); CI [48444003144](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48444003144) en verde, con 827 ejemplos (M924 a M927, sin registro), registrado en M928; commit documental de ese registro, `541c3eb`, publicado (M929) y con su mensaje verificado sin trailers (M930); CI [48444962493](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48444962493) en verde, con 827 ejemplos (M931, sin registro), registrado en M932. M880 a M912, M915 a M917, M919, M921, M924 a M927, M930 y M931 no tienen registro propio; la numeración está explicada en el README de GL-31 | [GL-31](docs/prompts/GL-31/README.md) |

**Mensajes sin registro, con su motivo.**

- **M248 y M249** (15/11/2026, 18:41 y 19:44 UTC): diagnósticos de producto
  y UX de solo lectura para orientar la entrega final. Los pedidos
  prohibían editar archivos, así que no se registraron cuando se hicieron.
  Su registro queda pendiente de la autorización de Pablo.
- **M260** (16/11/2026, 00:12 UTC): revisión de solo lectura de las
  decisiones pendientes de GL-13. El pedido prohibía editar archivos, así
  que no se registró cuando se hizo. Su registro queda pendiente de la
  autorización de Pablo.
- **M285 a M287** (16/11/2026, 18:58, 19:10 y 19:25 UTC): pedidos de GL-13
  (fila del plan y candidato de cierre, commit y push del archivo, y PR #9
  para el CI). Cada pedido limitaba los cambios a su alcance, así que no se
  registraron cuando se hicieron. Su texto literal está en la transcripción;
  el registro queda pendiente de la autorización de Pablo.
- **M288 a M295** (17/11/2026, de 14:53 a 22:37 UTC): revisiones de solo
  lectura y propuestas sin registrar (estado para la entrega final,
  revisión de H1–H5, propuesta de decisiones de H1–H5, revisión de producto
  y su actualización, y correos de las cuentas demo). M290 y M292 son
  reenvíos idénticos de M289 y M291. Los pedidos prohibían editar
  archivos. Su texto literal está en la transcripción; el registro queda
  pendiente de la autorización de Pablo.
- **M296 a M317** (del 17/11/2026 22:39 al 18/11/2026 01:38 UTC): README
  de la demo en la entrega 2, verificación del acceso a la demo, revert de
  GL-13 y README en `feature/entrega-2-pp`, cierre del PR #9, limpieza de
  worktrees, integración experimental descartada, revisiones y la
  preparación del paquete documental de la entrega final. Numerados en
  M366 por posición (opción A de Pablo): no tienen número las respuestas
  breves («dale», «Listo», «Ya estoy logueado», «Listo»), la notificación
  del sistema, la interrupción ni lo enviado a mitad de un turno, que
  quedó encolado; sí lo tienen la corrección enviada
  después de la interrupción y el texto pegado del README. Su texto literal
  está en la transcripción; sin registro, porque Pablo pidió registrar
  solo GL-15.
- **M340 a M342** (18/11/2026, 19:57 a 20:01 UTC): pedidos fuera del
  proyecto, sin registro (ver la etapa GL-15).
- **M366** (19/11/2026, 13:19 UTC): decisión de la numeración y pedido del
  registro de GL-15; fuera del rango registrado (M318 a M365).
- **M367 a M371** (del 19/11/2026 13:26 al 20/11/2026 01:19 UTC): revisión,
  correcciones y verificación del registro de prompts de GL-15, y su
  publicación con `eade6a6`. Numerados por posición (opción A); sin
  registro propio.
- **M372 a M382, M384 a M388 y M390** (del 20/11/2026 02:09 al 21/11/2026
  14:27 UTC): pedidos de la revisión de GL-14 (relevamiento, revisión de
  la tarea 0.4, correcciones documentales, validaciones, precisión de
  escenarios, ajustes de redacción y copias de diffs a `~/Descargas`).
  M381 es un reenvío idéntico de M380. Numerados por posición (opción A).
  Su texto literal está en la transcripción; Pablo pidió registrar solo
  M383, M389 y M391.
- **M392** (21/11/2026, 14:37 UTC): pedido de este registro y de la
  alineación de «sin textos de pantalla» en el diseño y el plan; fuera de
  los registros creados.
- **M393 y M394** (21/11/2026, 15:08 y 15:14 UTC): copia del diff a
  `~/Descargas` y commit local del paquete documental de GL-14
  (`0662e70`). Sin registro propio.
- **M403** (21/11/2026, 19:22 UTC): diagnóstico de solo lectura de la demo en Render
  frente a `feature/entrega-final-pp`. El pedido prohibía cambiar
  archivos. Sin registro propio.
- **M409** (21/11/2026, 21:11 UTC): copia de los documentos del
  borrador de GL-17 a `~/Descargas/gl-17-borrador/`. Sin registro
  propio.
- **M416** (21/11/2026, 22:48 UTC): ejecución única de
  `openspec validate --all --strict` (22 de 22). El pedido prohibía
  editar archivos. Sin registro propio.
- **M418 y M419** (22/11/2026, 02:16 y 12:46 UTC): copia de los
  documentos, los registros y las capturas de GL-17 a
  `~/Descargas/gl-17-implementacion/`, y la pregunta por la ubicación de
  las capturas nuevas. Sin registro propio.
- **M421 y M422** (22/11/2026, 12:51 y 12:54 UTC): preparación del stage
  de GL-17 y ajuste para dejar fuera la entrada de M403. Los pedidos
  prohibían editar archivos. Sin registro propio.
- **M428** (22/11/2026, 13:47 UTC): relevamiento de solo lectura de lo
  que puede hacer una administradora. El pedido prohibía editar
  archivos. Sin registro propio (ver GL-04).

## Entrega 2

**Fuente:** los mensajes originales de Pablo en la transcripción local de
la sesión de Claude Code (no publicada), copiados literalmente. No incluye
salidas de herramientas, respuestas del asistente, razonamientos internos
ni la transcripción completa. Cada archivo separa los metadatos, el texto
original y el resultado registrado.

**Herramientas.** Los pedidos se enviaron a **Claude Code (CLI)**, que los
ejecutó con **`claude-opus-5-5`** según el campo de modelo de las respuestas
en la transcripción. **Declaración de Pablo (03/11/2026):** los pedidos se
prepararon con ChatGPT en una conversación de acompañamiento y después se
pegaron en Claude Code. Esa conversación no está aportada como archivo y su
modelo no está verificado; no se reconstruye.

| Etapa | Mensajes | Resultado | Registro |
|---|---|---|---|
| Análisis de alcance previo a los tickets | M01–M06 | respuestas en la conversación y dos archivos en `~/Descargas`, no versionados | [00-analisis-alcance](docs/prompts/00-analisis-alcance/README.md) |
| GL-01. Base del producto (y cierre de E1) | M07–M09, M11, M12 | `cf44c0c` a `39d18c3`; CI 41528484840 y 41532204969 | [GL-01](docs/prompts/GL-01/README.md) |
| GL-01a. Avisos de seguridad | M10 (cierre en M12) | `2631edb` | [GL-01a](docs/prompts/GL-01a/README.md) |
| GL-02. Autenticación | M13–M15, M17, M18 | `2286d62` a `94e40a1`; CI 41551853981 y 41557336838 | [GL-02](docs/prompts/GL-02/README.md) |
| Replanificación por el feedback de LIDR | M19–M21 | `93b42ec` | [replanificacion-lidr](docs/prompts/replanificacion-lidr/README.md) |
| GL-03. Autorización mínima | M22–M24 (cambio pedido en M21) | `7263efd` a `092b548`; CI 41571299236 y 41571768783 | [GL-03](docs/prompts/GL-03/README.md) |
| GL-08. Datos ficticios de desarrollo | M25–M27 | `5025694` a `eacb16e`; CI 41621619815 y 41621897764 | [GL-08](docs/prompts/GL-08/README.md) |
| GL-05. «Personas» y ficha del líder | M28, M33, M35–M37, M61–M81 | PR [#3](https://github.com/pablo-wpify/growth-log-ai4devs/pull/3), integrado en `8d0e854`; CI 42398717466; comprobación manual E10 (M75–M77), archivo (M78) y cierre publicado en `6b9577f` (M80); CI 42419660424; registro de M80 en `4bac6e4` (M81) | [GL-05](docs/prompts/GL-05/README.md) |
| GL-01b. Rails 8.1.4.1 por avisos de seguridad | M38–M60 | PR [#2](https://github.com/pablo-wpify/growth-log-ai4devs/pull/2), integrado en `8ae8723`; CI 42380986492; archivado (M74) | [GL-01b](docs/prompts/GL-01b/README.md) |
| GL-06. Captura rápida, completar y marcar como lista | M83–M90, M94, M96–M124, M128–M131, M133–M140, M144–M177 | decisiones P-1, P-2, P-3 y P-11 aprobadas (M85) y P-19 a P-24, más P-25 y P-26 con números provisionales, decididas (M107; M108 repitió el texto); ajustes de revisión y tareas 0.1 a 0.3 marcadas (M114); números provisionales (M116; M117 repitió el texto); cambio aprobado e implementado (M120); PR [#4](https://github.com/pablo-wpify/growth-log-ai4devs/pull/4), integrado en `8c2f2ad`; CI 43609790733 y 43610547250; archivado (cierre en M178 a M189, sin registro) | [GL-06](docs/prompts/GL-06/README.md) |
| GL-07. Resumen por dimensión y cronología | M190–M194 | P-10 aprobada y alcance de 4.3, 4.4, 4.5 y 1.15 decidido (M192); detalles confirmados (M193); cambio aprobado e implementado, con 315 ejemplos en `bin/ci` (M194); PR [#5](https://github.com/pablo-wpify/growth-log-ai4devs/pull/5), integrado en `b835bde`; CI 43631292881 y 43632097169; archivado | [GL-07](docs/prompts/GL-07/README.md) |
| GL-09. Verificación E2E del recorrido núcleo | M202 | P-4 aprobada; cambio preparado e implementado, con 317 ejemplos en `bin/ci` (M202); PR [#6](https://github.com/pablo-wpify/growth-log-ai4devs/pull/6), integrado en `e0ceb4e`; CI 43634781960 y 43635205495; archivado | [GL-09](docs/prompts/GL-09/README.md) |
| Revisión de la entrega 2 | M206–M209 | auditoría de solo lectura (M206), correcciones documentales para la revisión externa (M207) y cambio de OpenSpec `gl-01b-runtime-toolchain-rails-8-1-4-1`, preparado (M208) y aprobado y archivado como `2026-11-14-gl-01b-runtime-toolchain-rails-8-1-4-1` (M209); publicado en `e5d678f` (M210, sin registro); CI 43639579889 | [revision-entrega-2](docs/prompts/revision-entrega-2/README.md) |
| GL-10. Demo temporal en Render | M211–M217, M237 | M211 detenido antes de editar (faltaba el archivo de partida); borrador documental del ticket y del cambio `gl-10-demo-temporal-render`, P-27 decidida y P-28 a P-31 abiertas (M212); P-28 y P-31 como recomendaciones y datos de la base actualizados (M213); P-28, P-29 y P-31 decididas, rama `feature/entrega-2-pp` con despliegue manual y conjunto demo aceptado (M214); implementación autorizada sin Render ni deploy e implementada en local, con 368 ejemplos en `bin/ci` (M215); revisión de solo lectura (M216) y correcciones de tres hallazgos (M217); publicado, integrado en `6177aef` (PR [#7](https://github.com/pablo-wpify/growth-log-ai4devs/pull/7); CI 43660072168 y 43660510488) y desplegado en Render (M218 a M235, sin registro); documentación reconciliada, con la comprobación manual parcial y la aclaración de que las variables de contraseña no se retiran (M237); P-30 pendiente; sin archivar | [GL-10](docs/prompts/GL-10/README.md) |
| GL-11. Presentación de la página de inicio de sesión | M236, M238–M240 | verificación previa sin bloqueos y borrador documental del ticket y del cambio `gl-11-presentacion-inicio-sesion`, con la capability nueva `sign-in-presentation` y P-32 abierta (M236); revisión de solo lectura sin contradicciones bloqueantes (M238); ajustes de redacción H1 a H7 y P-33 (ancho del formulario) registrada, pendiente (M239); P-32 y P-33 aprobadas e implementación autorizada, implementado en local con 15 pruebas nuevas y RSpec con 383 ejemplos y 0 fallos, y `bin/ci` bloqueado por avisos nuevos de gemas ajenos a GL-11 (M240); sin commit | [GL-11](docs/prompts/GL-11/README.md) |
| GL-12. Avisos de seguridad de `msgpack` y Puma | M241 | ticket y cambio `gl-12-avisos-msgpack-puma` (`skip_specs: true`); `msgpack` 1.8.7 y `puma` 8.0.3 con `bundle update --conservative --patch`; `bin/ci` con código 0 (383 ejemplos); sin commit | [GL-12](docs/prompts/GL-12/README.md) |
| Publicación de GL-10, GL-11 y GL-12 | M242 | verificación final, commits por ticket, push a `feature/entrega-2-pp`, CI remoto y deploy manual en Render, con la comprobación visual de `/session/new`; sin PR, merge ni archivo | [publicacion-gl-10-a-gl-12](docs/prompts/publicacion-gl-10-a-gl-12/README.md) |
| Cierre de la entrega 2 | M243–M245 | GL-10 y GL-12 archivados (GL-10 con CA8 parcial y P-30 abierta), GL-11 sin archivar hasta la comprobación manual de Pablo, README y plan actualizados; commit local y rama `feature/entrega-final-pp`, sin push (M243); la tarea 3.3 de GL-11 sigue sin cubrir con la evidencia aportada y GL-11 no se archiva (M244); su comprobación manual se difiere al cierre de la entrega final (M245) | [cierre-entrega-2](docs/prompts/cierre-entrega-2/README.md) |
| Registro de prompts | M29–M32 | PR [#1](https://github.com/pablo-wpify/growth-log-ai4devs/pull/1), integrado en `925e2ee`; CI 41629470056 | [registro-prompts](docs/prompts/registro-prompts/README.md) |

**Conteos.** La transcripción tiene 30 mensajes del usuario hasta este
registro, numerados por posición de M01 a M30:

- **M16** no es un pedido: es el resumen automático de contexto que genera
  Claude Code al continuar la sesión. No se registra ni se usa como fuente.
- Quedan **29 pedidos** de Pablo. El inventario anterior contaba 28 porque
  terminaba en M29, el pedido de inventario; M30 es el pedido que aprobó
  este registro.
- **M03, M04 y M05** son tres envíos del mismo texto. Por eso hay
  **27 textos distintos**, guardados en 27 archivos; el de M03 a M05 lista
  los tres envíos con su hora.

**Mensajes posteriores al registro inicial.** M31 a M177, M190 a M194, M202,
M206 a M209, M211 a M217 y M236 a M245 se registran en su etapa, con el mismo procedimiento literal, salvo M82, que
no está registrado, y las excepciones de GL-06 (M91 a M93, fuera del
proyecto; respuestas operativas; el comando `/chrome` y su salida; M96 con
el texto omitido). Ver las etapas GL-06, GL-07, GL-09, revisión de la
entrega 2, GL-10, GL-11, GL-12, la publicación de GL-10 a GL-12 y el cierre de la entrega 2.

**Mensajes sin registro, con su motivo.** Comprobado por posición, fecha y
texto en la transcripción del 14/11/2026 (hora UTC):

- **M178 a M189** (14:50 a 15:42): cierre, publicación, integración y
  archivo de GL-06. M178 indicó tomar M177 como cierre del registro de
  GL-06.
- **M195 a M201** (18:57 a 19:25): revisión del diff, ajustes de
  presentación, copia del diff a `~/Descargas`, publicación, integración y
  archivo de GL-07.
- **M203 a M205** (19:53 a 20:00): revisión de solo lectura, publicación,
  integración y archivo de GL-09.
- **M210** (20:49): publicación de las correcciones documentales de la
  entrega 2 (commit `e5d678f`, CI 43639579889).
- **M218 a M235** (15/11/2026, 00:48 a 03:21): publicación, integración
  y primer deploy de GL-10 en Render. Incluyen el PR #7, el merge
  `6177aef`, la inspección de solo lectura de Render y las
  indicaciones para el formulario del servicio web.

M195 a M201, M203 a M205, M210 y M218 a M235 no tienen una indicación de Pablo para omitirlos:
quedan sin registro, **pendiente de confirmación** si se agregan. Lo que
produjeron (commits, PR, CI y archivos) está en los tickets y en los
diseños archivados.

- **M34**, como M16, es el resumen automático de contexto que genera Claude
  Code al continuar la sesión: no es un pedido y no se registra.
- M31 y M32 se registraron después de su ejecución, a pedido de M35.
- **M42** es una copia pegada de una respuesta del asistente, sin pedido
  nuevo. Se registra con el texto omitido y no se declara literal.
- **M53 y M54**, y también **M58 y M59**, son dos envíos del mismo texto.
  Cada envío tiene su archivo.
- Un mensaje enviado a mitad de un turno («espera», 07/11/2026) quedó
  encolado en la transcripción, no como mensaje propio. No tiene número ni
  registro; se menciona en M52.
- **M75 y M76** son dos envíos del mismo pedido de E10: el primero quedó
  bloqueado porque la extensión de Chrome no se conectó, y el segundo se
  hizo en una sesión nueva de Claude Code, con otra transcripción. Cada
  envío tiene su archivo.
- **Respuestas operativas.** Durante M75 y M76, Pablo envió catorce
  respuestas breves y dos capturas de pantalla para avanzar los pasos. Por
  ejemplo, «ahora?» o «listo», y «1» para elegir entre opciones que había
  planteado el asistente. No contienen un pedido nuevo: no tienen número
  ni registro, igual que el mensaje encolado «espera». Se resumen en el
  resultado del pedido al que responden.
- M78 se registró primero como M75; M79 corrigió la numeración.
- **M82** (07/11/2026, en otra sesión) pidió versionar aparte el registro
  de M81. No está registrado: queda pendiente en la etapa GL-05.
- **M83 y M84** fueron pedidos de solo lectura que prohibían modificar
  archivos; se registraron después, al ejecutar M85, según la regla de `CLAUDE.md`. El comando `/chrome`
  enviado antes de M83 y el resumen automático de contexto de esa sesión no
  tienen número.

**Fidelidad y omisiones.** Cada texto es idéntico al mensaje fuente; solo se
quitaron las etiquetas de texto pegado que agrega Claude Code. Las
excepciones son M42, omitido por ser una respuesta del asistente, y M83,
que tiene un correo personal reemplazado por «[omitido: correo personal]» y
por eso no se declara literal íntegro. También M96 (GL-06), con el texto
omitido por ser material de referencia de otro proyecto con datos
personales. No hubo que omitir secretos en ningún pedido. Los pedidos contienen
rutas locales de proyecto (`~/code/...`) y el nombre de la cuenta pública
`pablo-wpify`, cuya publicación aprobó Pablo.

## Prompts clave de la entrega 2

Selección de cinco flujos entre los pedidos registrados en
[docs/prompts/](docs/prompts/), uno por etapa central del recorrido núcleo.
Cada uno enlaza su registro completo, con el texto literal.

**Herramientas, en todos los flujos:** ejecución en **Claude Code (CLI)**
con **`claude-opus-5-5`**, según el campo de modelo de las respuestas en la
transcripción. Preparación del pedido: con ayuda de **ChatGPT**, según la
declaración de Pablo; esa conversación no está aportada y su modelo no
está verificado. Objetivo, decisiones y aprobaciones: **Pablo**.

| # | Flujo | Pedidos | Sección de la plantilla | Resultado |
|---|---|---|---|---|
| 1 | Replanificación por el feedback de LIDR | M19, M21 | 1.2, 9, 10 | plan único de la entrega 2, recorrido núcleo, tickets GL-03 a GL-09, `CLAUDE.md` |
| 2 | Autorización mínima con pruebas primero | M22 | 2.5, 2.6, 3 | Pundit, denegar por defecto, personas y asignaciones, mutaciones |
| 3 | Captura rápida: decisiones y SDD de GL-06 | M85, M120 | 1.2, 3, 4, 2.6 | tabla `feedback_entries`, captura, completar y marcar como lista, matriz de privacidad |
| 4 | Resumen y cronología: decisiones de GL-07 | M192 | 1.3, 5 | resumen por dimensión, cronología y conteo, solo con entradas propias |
| 5 | E2E del recorrido núcleo | M202 | 2.2, 2.6 | pruebas en navegador con Capybara y `selenium-webdriver`, en el CI |

### Contexto avanzado y herramientas utilizadas en la entrega 2

Según los registros de [docs/prompts/](docs/prompts/), los archivos del
repositorio y la transcripción de la sesión:

| Elemento | ¿Se usó? | Evidencia |
|---|---|---|
| `CLAUDE.md` del proyecto | **sí**, desde el 03/11/2026 (P-12) | [CLAUDE.md](CLAUDE.md); creado con M21 y versionado en `93b42ec` |
| Contexto de OpenSpec y SDD | **sí** | [`openspec/config.yaml`](openspec/config.yaml); cada ticket con propuesta, specs, diseño y tareas; `openspec validate --all --strict` en cada etapa |
| Skills y comandos de OpenSpec | **presentes**, uso **pendiente de confirmación** | están versionados en `.claude/` (generados por OpenSpec); en los registros consta el uso directo del CLI `openspec`, no la invocación de esos skills |
| Servidores MCP | **sí**: Claude in Chrome | comprobaciones manuales en navegador E10 (GL-05, M75 y M76) y F17 (GL-06, M124) |
| Memoria persistente | **sí**, una nota | publicar siempre con la cuenta `pablo-wpify` (07/11/2026) |
| Subagentes | **no consta** | ningún registro los menciona |
| Instrucciones de la cuenta | **sí** | instrucciones generales de la cuenta, no específicas de este proyecto; no se publican |
| Herramientas del asistente | **sí** | terminal, lectura y edición de archivos, `git`, `gh` (PR y CI), Docker, OpenSpec CLI y Chrome sin interfaz (pruebas de sistema) |

---

### Flujo 1. Replanificación por el feedback de LIDR

*Secciones 1.2, 9 y 10 de la plantilla.*

| Campo | Detalle |
|---|---|
| Fase | planificación |
| Pedidos | [M19](docs/prompts/replanificacion-lidr/M19-2026-11-03-ajustar-el-plan-por-el-feedback-de-lidr.md) (03/11/2026) y [M21](docs/prompts/replanificacion-lidr/M21-2026-11-03-aprobacion-de-p-5-p-7-p-8-p-9-y-p-12-readme.md) (aprobación) |
| Contexto | plan anterior, anexos de la entrega 1 y feedback de LIDR |

**Extracto literal (M19):**

> Elegí un único documento como fuente vigente de la secuencia de trabajo.

**Resultado:** [plan de la entrega 2](docs/plan-entrega-2.md) como fuente
única, con el recorrido núcleo, los tickets GL-03 a GL-09, el alcance
diferido y una tabla de decisiones pendientes; README breve y `CLAUDE.md`
(M21). Versionado en `93b42ec`.

**Criterio humano (Pablo):** priorizar el recorrido núcleo; preparar
cuentas, personas y asignaciones con datos ficticios; diferir invitaciones,
administración y compartir, sin eliminarlos como requisito; aprobar P-5,
P-7, P-8, P-9 y P-12 (M21), después de precisarlas en M20.

### Flujo 2. Autorización mínima con pruebas primero

*Secciones 2.5, 2.6 y 3 de la plantilla.*

| Campo | Detalle |
|---|---|
| Fase | implementación (GL-03) |
| Pedido | [M22](docs/prompts/GL-03/M22-2026-11-03-aprobacion-documental-e-implementacion-de-gl-03.md) (03/11/2026) |
| Contexto | `CLAUDE.md`, cambio de OpenSpec `gl-03-autorizacion-minima` |

**Extracto literal:**

> Definí las excepciones de autorización por acciones concretas. Una nueva
> acción del controlador de sesiones no debe quedar exceptuada
> automáticamente.

**Resultado:** Pundit con política base que deniega, verificaciones de
autorización y alcance en cada acción, modelos de personas y asignaciones
con sus restricciones, y mutaciones registradas. Commits `93b42ec` y
`7263efd`; CI 41571299236.

**Criterio humano (Pablo):** revisar los archivos reales antes de corregir
un resumen pegado; distinguir en `CLAUDE.md` cargar `.env` de mostrar su
contenido; no agregar rutas, semillas ni permisos configurables; separar el
commit documental del de implementación.

### Flujo 3. Captura rápida: decisiones y SDD de GL-06

*Secciones 1.2, 3, 4 y 2.6 de la plantilla.*

| Campo | Detalle |
|---|---|
| Fase | decisiones de producto, SDD e implementación (GL-06) |
| Pedidos | [M85](docs/prompts/GL-06/M85-2026-11-13-aprobar-decisiones-y-preparar-gl-06.md) (decisiones y preparación) y [M120](docs/prompts/GL-06/M120-2026-11-13-aprobar-gl-06-e-implementar.md) (aprobación e implementación) |
| Contexto | `CLAUDE.md`, plan, cambio de OpenSpec `gl-06-captura-rapida`; extensión Claude in Chrome para la comprobación F17 |

**Extracto literal (M120):**

> Detenete e informa si una decisión documentada resulta insuficiente o
> contradictoria; no la resuelvas por inferencia.

**Resultado:** tabla `feedback_entries`, captura rápida en página propia,
completar y «Marcar como lista», con lectura por autoría y 404 por URL
directa; seis mutaciones detectadas. Integrado con el
[PR #4](https://github.com/pablo-wpify/growth-log-ai4devs/pull/4).

**Criterio humano (Pablo):** aprobar las dimensiones, las señales y sus
etiquetas (P-1, P-2), exigir señal y dimensión para «lista» (P-3) y diferir
el formulario completo (P-11) en M85; decidir P-19 a P-26; no dar por
resuelto PT-11; cerrar la comprobación en navegador F17 como **parcial**.

### Flujo 4. Resumen y cronología: decisiones de GL-07

*Secciones 1.3 y 5 de la plantilla.*

| Campo | Detalle |
|---|---|
| Fase | decisiones de producto y SDD (GL-07) |
| Pedido | [M192](docs/prompts/GL-07/M192-2026-11-14-confirmar-decisiones-y-preparar-gl-07.md) (14/11/2026); detalles en M193 y aprobación en M194 |
| Contexto | `CLAUDE.md`, plan, mock 1 del Anexo E, cambio de OpenSpec `gl-07-resumen-cronologia` |

**Extracto literal:**

> Presentame los documentos para revisión antes de implementar.

**Resultado:** resumen por dimensión solo con entradas propias listas,
cronología ascendente con los borradores marcados «fuera del resumen» y
conteo en «Personas», con cuatro mutaciones del alcance detectadas.
Integrado con el [PR #5](https://github.com/pablo-wpify/growth-log-ai4devs/pull/5).

**Criterio humano (Pablo):** decidir P-10 (orden y desempate de la
cronología), los textos de 4.4 y 4.5, el alcance parcial de 4.3 y 1.15, y
mantener diferidos los filtros y el origen «compartida con vos».

### Flujo 5. E2E del recorrido núcleo

*Secciones 2.2 y 2.6 de la plantilla.*

| Campo | Detalle |
|---|---|
| Fase | decisión de herramienta e implementación (GL-09) |
| Pedido | [M202](docs/prompts/GL-09/M202-2026-11-14-implementar-gl-09-e2e.md) (14/11/2026) |
| Contexto | `CLAUDE.md`, plan, specs vigentes, cambio de OpenSpec `gl-09-e2e-recorrido-nucleo`, GitHub Actions |

**Extracto literal:**

> No agregues requisitos de entrega que no estén en el plan; señalá aparte
> cualquier diferencia que encuentres con la consigna del curso.

**Resultado:** dos pruebas en Chrome sin interfaz (recorrido núcleo y rama
negativa de privacidad), escritas antes de la herramienta y verificadas con
cuatro mutaciones; 317 ejemplos en verde en local y en el CI remoto.
Integrado con el [PR #6](https://github.com/pablo-wpify/growth-log-ai4devs/pull/6).

**Criterio humano (Pablo):** elegir la herramienta (P-4: pruebas de sistema
de RSpec con Capybara y `selenium-webdriver`); fijar el alcance y dejar
fuera lo diferido; pedir una revisión de solo lectura antes de autorizar la
publicación y el cierre.

### Secciones de la plantilla en la entrega 2

Las secciones 1.2, 1.3, 2.2, 2.5, 2.6, 3, 4, 5, 9 y 10 tienen al menos un
flujo arriba. La sección 7 (pull requests) no tiene un flujo propio: cada
PR se abrió con un pedido de publicación. Los de los PR #1 a #3 están
registrados en sus etapas (M31, GL-01b y M70); los de los PR #4 a #6
quedaron en los tramos sin registro (M178 a M189, M200 y M204).

## Entrega 1 (registro histórico)

> Flujos de trabajo con asistentes de IA en la preparación de la primera
> entrega de Growth Log, con su herramienta, modelo, fase, resultado y
> criterio humano. El texto de cada prompt está en el [Anexo F](anexos/anexo-f-registro-prompts.md). La
> plantilla pide hasta 3 prompts por sección; cada flujo indica a qué
> sección corresponde.

## Quién hizo qué

En la preparación de esta entrega, **Pablo definió el objetivo y tomó
decisiones; los pedidos se prepararon con ayuda de ChatGPT y se ejecutaron
con Claude Code.** Cada parte se atribuye solo hasta donde llega la
evidencia:

| Parte del trabajo | Quién o qué | Evidencia |
|---|---|---|
| Objetivo y decisiones | **Pablo** | reflejados en los pedidos y en la elección entre las opciones que presentó el asistente |
| Preparación de los pedidos | con ayuda de **ChatGPT** | solo lo declarado por Pablo el 27/10/2026. No se conservan esas conversaciones, no consta el modelo y no se puede distinguir qué parte de cada texto aportó ChatGPT |
| Ejecución | **Claude Code (CLI)** con **Claude Opus 5.5** (`claude-opus-5-5`) | comprobado en la transcripción local de la sesión del 27/10/2026 (no se comparte): texto literal, herramienta y modelo de cada flujo |

## Contexto avanzado y herramientas utilizadas

Lo que se usó realmente en la preparación de esta entrega, según la
transcripción de la sesión y los archivos de configuración:

| Elemento | ¿Se usó? | Evidencia |
|---|---|---|
| Skills | **no** | ninguna invocación en la transcripción |
| Subagentes | **sí, uno**: `web-fetch`, para leer la publicación de LinkedIn que inspira la matriz de confiabilidad (27/10/2026) | transcripción |
| `CLAUDE.md` del proyecto o del usuario | **no** | no existe en las carpetas de trabajo ni en la configuración del usuario |
| Rules | **no** | no hay archivos de reglas |
| Memoria persistente | **no** | el directorio de memoria del proyecto está vacío |
| Servidores MCP | **no** | ninguna llamada a herramientas MCP |
| Instrucciones de la cuenta | **sí** | el entorno tenía instrucciones generales configuradas en la cuenta, no específicas de este proyecto, sobre cómo organizar y delegar el trabajo. No se publican. |
| Herramientas del asistente | **sí** | terminal, lectura y edición de archivos y una pregunta al usuario. Con ellas: scripts de Python para generar y verificar la documentación, Chrome sin interfaz para renderizar los diagramas y los mocks, y `gh` en modo lectura para obtener la plantilla del curso. |

## Qué se publica

Este registro publica **cuatro flujos** de la preparación de la entrega. Otros
flujos de la misma preparación (por ejemplo, la elaboración de los mocks y
las revisiones de la documentación) **no se incluyen** en esta versión
pública. Dentro de los prompts publicados, los fragmentos omitidos están
marcados como «[fragmento omitido]»; el resto es literal.

## Resumen

| # | Flujo | Fase | Sección de la plantilla | Resultado |
|---|---|---|---|---|
| 1 | Política de privacidad para varios líderes | diseño de producto | 1.2, 2.5, 3, 5 | PP-1 a PP-7 propuestas, criterios y decisiones D1 a D5 |
| 2 | La presentación como fuente de la visión | producto | 1.1 | problema, destinatarios e hipótesis de valor HV-1 a HV-6 |
| 3 | Arquitectura, modelo de datos y stack | diseño técnico | 2, 3, 4, 6 | arquitectura, modelo conceptual, stack con alternativas, tickets y ADR |
| 4 | Decisiones de administración, compartición y salida de un autor | decisiones de producto | 1.2, 2.5, 2.6, 3, 4, 5, 6 | D1, D2, D5 y AM-1 a AM-5 registradas, H1 separada, modelo, ticket MVP-BE-2 y casos PT-1 a PT-12 |

---

## Flujo 1. Política de privacidad para varios líderes

*Secciones 1.2, 2.5, 3 y 5 de la plantilla.*

| Campo | Detalle |
|---|---|
| Fase | diseño de producto: privacidad y autorización |
| Herramientas | Ejecución: Claude Code (CLI) con Claude Opus 5.5 (`claude-opus-5-5`), comprobado en la transcripción. Preparación del pedido: con ayuda de ChatGPT, según lo declarado por Pablo; sin registro propio. Objetivo y decisiones: Pablo. |
| Fecha | 27/10/2026 |

**Extracto literal:**

> La regla general es privacidad por defecto y compartición explícita:
>
> Diferenciá «lista» de «compartida»: el estado indica que la entrada
> está preparada; la visibilidad determina quién puede verla.

Texto completo: [Anexo F, flujo 1](anexos/anexo-f-registro-prompts.md#flujo-1-política-de-privacidad-para-varios-líderes).

**Resultado:** política propuesta PP-1 a PP-7, criterios propuestos en las
cinco historias (entre ellos 3.9, 4.11 y 4.12), el ticket de base de datos
condicionado a las decisiones y los riesgos asociados.

**Criterio humano (Pablo):**

- Growth Log es para varios líderes en una misma instancia;
- privacidad por defecto y compartición explícita;
- «lista» no es «compartida»;
- dejar abiertas D1 a D5, sin anticipar el diseño de tablas.

---

## Flujo 2. La presentación como fuente de la visión

*Sección 1.1 de la plantilla.*

| Campo | Detalle |
|---|---|
| Fase | producto: visión, problema e hipótesis |
| Herramientas | Ejecución: Claude Code (CLI) con Claude Opus 5.5 (`claude-opus-5-5`), comprobado en la transcripción. Preparación del pedido: con ayuda de ChatGPT, según lo declarado por Pablo; sin registro propio. Objetivo y decisiones: Pablo. |
| Fecha | 27/10/2026 |

**Extracto literal:**

> En particular, no presentes como resultados medidos la captura en
> 30 segundos, la reducción de sesgos o la mejora de las evaluaciones.
>
> Integrá estas conclusiones a la propuesta de documentación y citá
> el PDF como fuente de la visión.

Texto completo: [Anexo F, flujo 2](anexos/anexo-f-registro-prompts.md#flujo-2-la-presentación-como-fuente-de-la-visión).

**Resultado:** el problema, los destinatarios y el supuesto de adopción
tomados de la presentación «El problema de evaluar de memoria», y la tabla
de hipótesis de valor HV-1 a HV-6.

**Criterio humano (Pablo):**

- usar la presentación como fuente de la visión, sin publicarla;
- tratar la captura en unos 30 segundos, la reducción del sesgo y la mejora
  de las evaluaciones como hipótesis, no como resultados;
- distinguir la privacidad efectiva y el acceso de la persona acompañada
  entre propuesta y decisión abierta.

---

## Flujo 3. Arquitectura, modelo de datos y stack

*Secciones 2, 3, 4 y 6 de la plantilla.*

| Campo | Detalle |
|---|---|
| Fase | diseño técnico del MVP |
| Herramientas | Ejecución: Claude Code (CLI) con Claude Opus 5.5 (`claude-opus-5-5`), comprobado en la transcripción. Preparación del pedido: con ayuda de ChatGPT, según lo declarado por Pablo; sin registro propio. Objetivo y decisiones: Pablo. |
| Fecha | 27/10/2026 |

**Extracto literal:**

> Tomá esto como propuesta inicial, no como una decisión irrevocable ni
> como una descripción de lo que ya está construido.
>
> No afirmes que los permisos, el CI, los backups o el despliegue existen:
> son requisitos o propuestas hasta que se implementen y verifiquen.

Texto completo: [Anexo F, flujo 3](anexos/anexo-f-registro-prompts.md#flujo-3-arquitectura-modelo-de-datos-y-stack).

**Resultado:** la arquitectura propuesta, el modelo conceptual con cinco
entidades, la tabla de stack y alternativas, las rutas propuestas, los
tickets MVP-DB-1, MVP-BE-1 y MVP-FE-1, la matriz de confiabilidad y los
borradores de ADR (Anexo D).

**Criterio humano (Pablo):**

- partir de un monolito Rails con PostgreSQL como propuesta a evaluar, no
  como decisión, y no fijar versiones sin verificar;
- al revisar el resultado: incluir en H4 la consulta cronológica de la
  evidencia, tratar la calibración como un uso posible sin puntaje calculado
  y presentar la desactivación de autores y las filas de compartición como
  alternativas sujetas a D5 y D2.

---

## Flujo 4. Decisiones de administración, compartición y salida de un autor

*Secciones 1.2, 2.5, 2.6, 3, 4, 5 y 6 de la plantilla.* Dos pedidos: 4a
registra D1, D2 y D5; 4b, las reglas que cierran sus ambigüedades.

| Campo | Detalle |
|---|---|
| Fase | decisiones de producto y alineación de la documentación |
| Herramientas | Ejecución: Claude Code (CLI) con Claude Opus 5.5 (`claude-opus-5-5`), comprobado en la transcripción. Preparación del pedido: con ayuda de ChatGPT, según lo declarado por Pablo; sin registro propio. Objetivo y decisiones: Pablo. |
| Fecha | 27/10/2026 |

**Extracto literal:**

> - Ser administrador no permite leer todo el feedback. Para consultar
>   entradas se aplican las mismas reglas de autoría y compartición.
>
> No inventes decisiones adicionales. Si aparece una ambigüedad que afecte
> permisos, señalala y proponé una resolución sin darla por aceptada.

**Extracto literal del pedido 4b:**

> AM-3. Revocación administrativa
> - El administrador puede revocar una compartición concreta sin leer
>   el contenido de la entrada.
>
> No amplíes el alcance con otras funciones. Si aparece una contradicción,
> explicala y proponé el ajuste mínimo; no inventes decisiones de producto.

Texto completo: [Anexo F, flujo 4](anexos/anexo-f-registro-prompts.md#flujo-4-decisiones-de-administración-compartición-y-salida-de-un-autor).

**Resultado del pedido 4a:** la política PP-1 a PP-8 con D1, D2 y D5 como decisiones de
Pablo, H1 separada entre administrador y líder (59 criterios en total), el
modelo con capacidad de administrador, asignaciones con inicio y fin y
comparticiones ligadas a la asignación, el ticket MVP-BE-2, los casos de
prueba PT-1 a PT-6 y las ambigüedades AM-1 a AM-5 con resoluciones
propuestas. Con el pedido 4b: las reglas AM-1 a AM-5 como decisiones, la
regla PP-9 de lectura por autoría, la entidad de invitaciones, el registro
de revocación, 67 criterios y los casos PT-7 a PT-12.

**Criterio humano (Pablo):**

- aceptar D1, D2 y D5 con las condiciones del pedido;
- conservar cinco historias sin forzar el conteo de criterios;
- pedir que las ambigüedades se señalen con una resolución propuesta, sin
  darlas por aceptadas;
- después, aceptar las reglas AM-1 a AM-5, la visibilidad de los nombres de
  otros líderes y los criterios 3.9, 4.11 y 4.12, sin ampliar el alcance.

### Caso concreto: reasignar a un líder sin reactivar comparticiones

Reconstruido con los pedidos 4a y 4b ([Anexo F](anexos/anexo-f-registro-prompts.md#flujo-4-decisiones-de-administración-compartición-y-salida-de-un-autor)),
los commits de la rama de entrega y el
[ADR-4](anexos/anexo-d-decisiones-arquitectura.md#adr-4-cómo-se-registra-una-compartición).
No agrega pasos ni intervenciones que no estén registrados.

- **Situación inicial.** Antes del flujo 4 (commit `ee84919`), el modelo
  registraba cada compartición con el usuario destinatario
  (`recipient_id`), como alternativa sujeta a D2, que estaba abierta. No
  estaba definido qué pasaba con una compartición si terminaba la
  asignación del destinatario y después volvían a asignarlo.
- **Decisión de Pablo** (pedido 4a): la reasignación no recupera permisos
  anteriores.

  > - Si vuelve a ser asignado, las comparticiones anteriores no recuperan
  >   vigencia automáticamente: el autor debe compartir nuevamente.

  El pedido dejó el cómo al asistente: «Asegurar que una nueva asignación
  no reactive permisos antiguos».
- **Propuesta técnica del asistente** (resultado del pedido 4a, commit
  `fc00bc4`): ligar cada compartición a una asignación concreta del
  destinatario (`assignment_id` en lugar de `recipient_id`) y, al
  reasignar, crear una asignación nueva en lugar de reabrir la anterior.
  Una compartición vale solo mientras su asignación esté activa, y la
  asignación nueva empieza sin comparticiones. Está en el
  [modelo de datos](README.md#31-diagrama-del-modelo-de-datos).
- **Revisión y ajustes.**
  - El mecanismo sigue registrado como **propuesta, no como decisión**:
    ADR-4 lo presenta como «propuesta adicional, no decidida».
  - En el pedido 4b, Pablo decidió AM-1, que aplica la misma regla a un
    líder que vuelve a ser asignado: «Volver a estar asignado no reactiva
    comparticiones que hayan perdido vigencia como destinatario». Se
    reflejó en el caso PT-11.
  - Al precisar la nulabilidad del modelo (commit `dd94528`) quedó
    explícito que `assignment_id` es obligatorio y que una asignación
    activa tiene `ended_at` vacío.
- **Especificación resultante:**
  - el criterio [5.10](anexos/anexo-a-historias.md#h5-explorar-y-compartir-feedback-feed);
  - el caso de prueba propuesto [PT-4](anexos/anexo-a-historias.md#casos-de-prueba-de-permisos-pt);
  - la regla «una compartición vale mientras su asignación esté activa» de
    las [reglas que cruzan entidades](README.md#32-descripción-de-entidades-principales);
  - un criterio de [MVP-DB-1](README.md#mvp-db-1-modelo-de-administración-asignaciones-autoría-y-compartición-base-de-datos):
    terminar una asignación y crear otra para el mismo líder y la misma
    persona no deja vigente ninguna compartición anterior.
- **Verificación prevista:** tests de modelo de MVP-DB-1 y tests de
  peticiones de MVP-BE-1 que cubran PT-4, incluida la petición directa por
  URL.

**Estado:** se revisó la coherencia de la documentación entre el modelo, los
criterios, los casos de prueba y los tickets, con scripts de verificación
de enlaces, referencias y conteos. **El comportamiento todavía no está
implementado ni probado: PT-4 es un caso propuesto, no un test
ejecutado.**

---

## Secciones de la plantilla sin prompts registrados

| Sección | Estado |
|---|---|
| 2.6. Tests | **Pendiente:** no hay tests ni prompts que los generen todavía. |
| 7. Pull requests | **Pendiente:** corresponde a entregas siguientes. |
