# GL-28. Revocación administrativa de comparticiones (I8: T8.1)

> Ticket de la entrega final de Growth Log. GL-28 es el siguiente ID libre
> después de GL-27: no aparece en el repositorio, los cambios de OpenSpec,
> las ramas ni el historial. Cambio de OpenSpec:
> [`gl-28-revocacion-administrativa`](../../openspec/changes/archive/2026-12-09-gl-28-revocacion-administrativa/proposal.md),
> archivado (M854).
> **Estado (09/12/2026): publicado en `a6cb857`, con el CI remoto en verde
> según Pablo ([48298996951](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48298996951), 818 ejemplos y 0 fallos;
> tarea 4.1), archivado y desplegado en `66247bc`, según Pablo.** El
> despliegue se hizo en el despliegue final conjunto, por decisión de
> Pablo (M854); la comprobación de GL-28 en Render no está registrada. Conformidad visual de Pablo (M850) sobre la sección a 1280 y
> 375 px y el estado de motivo vacío a 375 px; no se revisaron otros
> tamaños. Pedido por Pablo
> («Implementemos I8 / T8.1 como GL-28», M849), con documentación SDD e
> implementación en el mismo paso, a partir del análisis previo (M847).
> P-102 a P-109 son las recomendaciones de ese análisis, aprobadas por
> Pablo en M849.

## Problema

La administración no puede ver ni revocar comparticiones. Si el autor de
una entrada compartida queda desactivado, nadie puede cortar esa
compartición (RN-9). El criterio 1.13 y PT-10 no se cumplen, y PT-1 no
tenía una prueba de punta a punta que incluyera el feed.

## Fuente

- **Anexo G, I8:** «el administrador consulta las comparticiones vigentes
  con metadatos mínimos y revoca una con un motivo obligatorio, sin
  leerla». Decisión que lo bloqueaba: qué metadatos ve el administrador
  (detalle de AM-3); la resolvió Pablo con P-102.
- **T8.1:** consulta y revocación administrativa; criterio 1.13; depende de
  T4.4 (GL-19) y T6.1 (GL-25); aceptación: pasan PT-10 y PT-1 completo,
  incluido el feed.
- **Anexo A:** 1.13, PP-5, PP-8, PT-1 y PT-10.
- **Anexo C:** AM-3 (revocar una compartición concreta sin leer la
  entrada; se registra quién, cuándo y por qué), RN-9, RN-11 y la
  propuesta de metadatos y de motivo de C.3.

## Alcance

- Sección «Comparticiones» en la navegación interna de la administración,
  con las comparticiones vigentes, 20 por página.
- Cada fila: nombre de la persona, del autor y del destinatario, y fecha y
  hora de la compartición. Sin correos ni contenido de la entrada.
- Revocar una compartición con motivo obligatorio y confirmación del
  navegador. Se guarda quién, cuándo y por qué en la compartición, sin
  sobrescribir una revocación anterior.
- El motivo no se muestra en ninguna vista y se filtra en los logs.
- Pruebas de PT-10 y de PT-1 de punta a punta, incluido el feed.

## Decisiones (P-102 a P-109)

| # | Decisión |
|---|---|
| P-102 | Metadatos: nombres de la persona, del autor y del destinatario, y fecha y hora de la compartición. Sin correos, por minimización de datos: los nombres alcanzan para identificar la compartición. Nunca contexto, evidencia, impacto, señal, dimensión ni fecha del hecho |
| P-103 | Una sección «Comparticiones» en la navegación interna («Personas · Cuentas · Comparticiones»), con todas las vigentes de la más reciente a la más antigua, sin filtros |
| P-104 | Vigente: sin revocar y con la asignación del destinatario activa, el mismo criterio de «Lista · compartida con N». Incluye las de personas inactivas, que vuelven al reactivarlas (P-80); excluye las de asignaciones terminadas, que no vuelven (P-79) |
| P-105 | Motivo obligatorio para la administración: texto libre, sin espacios solos y sin límite de largo, como el contexto de una entrada. El autor sigue revocando sin motivo (P-81). Una revocación anterior no se sobrescribe |
| P-106 | El motivo no se muestra en la lista ni al autor ni al destinatario, y se filtra en los logs |
| P-107 | Sin historial de revocadas ni notificaciones |
| P-108 | Motivo en el formulario de cada fila y confirmación del navegador antes de enviar, como P-83 y GL-26; 20 por página con «Anterior», «Siguiente» y «Página N de M», como P-97 |
| P-109 | PT-1: la administradora queda asignada a la persona por otra administradora, porque P-58 le impide asignarse a sí misma |

## Fuera de alcance

- Mostrar el motivo o el historial de revocaciones.
- Cambiar la revocación del autor (GL-19, P-81 y P-86).
- Ampliar la autorización del autor o de la administración sobre entradas.
- Despliegue: lo decide Pablo después de publicar.

## Publicación y cierre (09/12/2026)

- **Commit (M851):** `a6cb8579e129fcc8ece2ff6cb9cd65b7171526e3`
  («feat(gl-28): revocar comparticiones desde la administración»), sobre
  `65d59e5`.
- **Publicación (M851):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, sin force y sin `origin`,
  con la cuenta `pablo-wpify`; después se restauró `ppeuscovich-collab`.
- **CI [48298996951](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48298996951) (M852 y M853):** `success` al
  primer intento, con `scan_ruby`, `scan_js` y `lint` en success y `test`
  con 818 ejemplos y 0 fallos, según el resultado informado por Pablo
  (M854).
- **Despliegue:** diferido al despliegue final conjunto, por decisión de
  Pablo (M854). Según Pablo, el deploy final de Render llegó a `66247bc` desde `feature/entrega-final-pp`, que lo incluye (fecha del deploy no verificada).
- **Archivo (M854):** cambio archivado en
  [`openspec/changes/archive/2026-12-09-gl-28-revocacion-administrativa`](../../openspec/changes/archive/2026-12-09-gl-28-revocacion-administrativa/).
- **Cierre documental (M854):** commit `75d7255` («docs(gl-28): archivar
  incremento sin desplegar»); su CI [48302832048](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48302832048), consultado en M866, terminó en
  `success` al primer intento, con `scan_ruby`, `scan_js`, `lint` y
  `test` en success y 818 ejemplos y 0 fallos.

## Pendiente

- Comprobar GL-28 en Render: ya está desplegado en `66247bc`, pero la
  comprobación no está registrada.
