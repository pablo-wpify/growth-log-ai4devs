# M672. Estabilizar la prueba de sistema de T1.3

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `mantenimiento-pruebas` |
| Tipo | mantenimiento de pruebas |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `eb09337456eedce8fa5a0d4cf4150adc1d30f367c80a6b043b759adce718bc79` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M672 | 2026-12-06 22:09:06 |

**Numeración:** M672, por posición en la transcripción, con el mismo
procedimiento que las etapas anteriores (las notificaciones automáticas de
tareas no se numeran).

## Texto original

````text
Autorizo estabilizar en un cambio de mantenimiento separado la prueba
spec/system/people_administration_spec.rb[1:4] de T1.3.

Verificá primero rama, HEAD y estado de Git. Inspeccioná la prueba y el
registro del CI; reproducí el escenario localmente antes de cambiarlo.
Diagnosticá la interacción entre Selenium y la navegación Turbo, y hacé el
ajuste mínimo justificado por esa evidencia. No agregues sleeps ni reintentos
genéricos. No modifiques código de aplicación, GL-19 ni otros specs; si la
causa exige ampliar ese alcance, detenete y reportalo.

Después ejecutá varias veces el ejemplo afectado y bin/ci, además de
git diff --check. No hagas stage, commit, push ni ejecutes o reintentes CI
remoto. Mostrame el diagnóstico, el diff y el estado de Git.
````

## Resultado registrado

- **Estado inicial:** rama `feature/entrega-final-pp`, HEAD
  `49b14ba5c5a50394defa7807b480cdfe13490c8d`, sin cambios fuera de
  `.claude/`.
- **Diagnóstico:** carrera de Selenium durante navegaciones completas por
  formularios con Turbo desactivado; Chrome devuelve un `UnknownError`
  («Node with given id does not belong to the document») que Capybara no
  reintenta.
- **Ajuste:** solo en `spec/system/people_administration_spec.rb`: después
  de cada envío sin Turbo, una espera XPath con `visible: :all` de algo que
  solo tiene el documento nuevo. Sin esperas fijas ni reintentos; el
  comportamiento de la aplicación no cambia.
- **Evidencia local:** antes del ajuste, 8 fallas en 80 corridas de
  `[1:4]`; después, `[1:4]` (375 px) 180 de 180, `[1:3]` (1280 px) 30 de
  30, el archivo completo 10 de 10 y `bin/ci` en código 0, con 699
  ejemplos y 0 fallos.
- **Ticket:** [GL-20](../../tickets/GL-20-estabilizar-prueba-sistema-t1-3.md),
  creado después, en M675.
- **Sin hacer:** stage, commit, push ni CI remoto.
