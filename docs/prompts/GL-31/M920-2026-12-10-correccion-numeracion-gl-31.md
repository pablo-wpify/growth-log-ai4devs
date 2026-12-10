# M920. Corrección de la numeración y publicación del cierre de GL-31

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-31` |
| Tipo | corrección del registro, stage, commit, push y consulta del CI |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `b7b97a1345f49490b4e7927a1b97283f066c27b8d485607e302b2cc324667080` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M920 | 2026-12-10 00:47:42 |

**Numeración:** M920, por posición en la transcripción, con la opción A
de M366: el siguiente después de M919, sin mensajes entre los dos. Ver el
[README de GL-31](README.md). Se registra en el mismo paso porque el
pedido lo indica.

## Texto original

````text
Autorizo corregir la numeración de GL-31, crear el commit documental, publicarlo y consultar una sola vez su CI.

Base esperada: `/home/pablo/code/ai4devs-entrega-1-pp`, rama `feature/entrega-final-pp`, HEAD `c63903d`.

Numeración: aplica estrictamente la opción A registrada en M366:
- No numeres respuestas breves, interrupciones ni mensajes encolados a mitad de turno.
- No numeres comandos ni notificaciones de tareas.
- Cuenta la imagen como dos posiciones, según el precedente M72–M73.
- Numera las preguntas breves que solicitan información, como «ahora?» y «¿terminó el CI?».
Reconstruye la secuencia desde M879 usando la transcripción disponible. No supongas números: verifica texto, hora, orden y SHA-256.

Al empezar, confirma raíz, rama, HEAD, stage y `git status`; lee CLAUDE.md. Si la base difiere o hay cambios ajenos, detente y explícamelo. Conserva `.claude/` fuera del stage.

Corrige los registros GL-31 cuya numeración no sea confiable (incluidos M928, M929 y M933), sus nombres de archivo, sus referencias en README, `prompts.md`, ticket, plan y documentos OpenSpec. Actualiza los índices necesarios. Registra también este pedido solo con el siguiente número verificable. No inventes horas, textos, hashes ni mensajes.

Mantén el contenido y el resultado del CI ya archivados:
- run `48441144115`, commit `c63903d`;
- `scan_ruby`, `scan_js`, `lint` y `test` en success;
- 827 ejemplos, 0 fallos.
No consultes ese run de nuevo.

Valida `openspec validate --all --strict`, `git diff --check` y los enlaces locales modificados. No repitas pruebas de código. Muestra las rutas y el diff antes de stagear. Luego stagea solo los documentos y registros de GL-31, ruta por ruta; ejecuta `git diff --cached --check` y confirma que no haya código ni `.claude/`.

Crea un commit convencional sin trailers, verifica SHA, padre, mensaje, archivos y estado. Publica solo ese commit, sin force ni `origin`, en `pablo-wpify/growth-log-ai4devs`, rama `feature/entrega-final-pp`, remoto `growth-log-publico`. Verifica la cuenta con `gh api user` y restaura al terminar la cuenta activa previa `ppeuscovich-collab`.

Después del push, consulta una vez el CI de este commit. Si no aparece o sigue en curso, informa el estado y detente; no esperes ni reintentes. No despliegues ni toques Render o la base de datos.
````

## Resultado registrado

- **Base:** rama `feature/entrega-final-pp`, HEAD `c63903d`, stage vacío;
  los únicos cambios eran el cierre de GL-31 de M918, sin commitear, y
  `.claude/` sin seguimiento.
- **Numeración corregida:** secuencia reconstruida desde M879 con la
  opción A de M366. Los pedidos de GL-31 pasaron de M928, M929 y M933 a
  M913, M914 y M918; las consultas «termino el ci?», de M927 y M930 a
  M932 a M912 y M915 a M917, y el pedido detenido, de M934 a M919. Se
  renombraron los tres registros y se corrigieron las referencias en el
  README de GL-31, `prompts.md`, el ticket, el plan y los documentos
  archivados de OpenSpec. Los textos, las horas y los SHA-256 no
  cambiaron (comprobado contra la transcripción).
- **CI de `c63903d`:** se conserva lo ya registrado (48441144115, los
  cuatro jobs en success, 827 ejemplos y 0 fallos), sin volver a
  consultarlo.
- **Commit, push y CI de este cierre:** este registro formó parte del
  commit que el pedido autorizó, así que su resultado se agregó después
  (M922):
  - **Commit:** `130c25e3eb7caeff41abeff3ca1403e5d1377ad1` («docs(gl-31):
    archivar mantenimiento de addressable»), padre `c63903d`, con 12
    archivos; publicado con push fast-forward `c63903d..130c25e` en
    `growth-log-publico/feature/entrega-final-pp`, con la cuenta
    `pablo-wpify` verificada con `gh api user`, y después se restauró
    `ppeuscovich-collab`.
  - **CI:** la consulta única de M920, después del push, no encontró
    ejecuciones. La consulta de M921, con `pablo-wpify` y restaurando
    después `ppeuscovich-collab`, encontró [48443093314](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48443093314)
    sobre `130c25e` en `success`: `scan_ruby`, `scan_js`, `lint` y `test`
    en success, con 827 ejemplos y 0 fallos. No es el CI de `c63903d`
    (48441144115).
- **Sin hacer:** pruebas de código, deploy ni cambios en Render o la base.
