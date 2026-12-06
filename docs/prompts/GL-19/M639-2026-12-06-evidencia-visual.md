# M639. Evidencia visual de GL-19 (tarea 3.2)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-19` |
| Tipo | verificación visual |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `2739afd380902e70c8e0d79d547e87a75a48b22796135164eb512425b1584b8e` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M639 | 2026-12-06 16:31:14 |

**Numeración:** M639, por posición en la transcripción, con el mismo
procedimiento que M603 a M627 (las notificaciones automáticas de tareas no
se numeran).

## Texto original

````text
Prepará capturas para revisar visualmente GL-19, tarea 3.2, usando una base descartable y datos ficticios. Mostrá a 1280 px y 375 px:
- el detalle del autor, con selector de destinatario y «Compartida con»;
- el detalle de la entrada como destinatario, en solo lectura;
- la ficha/listado con una entrada recibida, distinguiendo conteos y «Registrar la primera» según la regla acordada.
Incluí estados y avisos tras compartir y revocar; comprobá foco por teclado y ausencia de desplazamiento horizontal en móvil. No uses ni modifiques la base de desarrollo. Al terminar, elimina la base, credenciales temporales, perfil y servidor de prueba. No cambies archivos del repositorio, no marques la tarea 3.2 como conforme y no hagas stage, commit ni push. Informá las capturas y mediciones para que Pablo dé el veredicto.
````

## Resultado registrado

- **Capturas:** 14 de página completa y `mediciones.json` en
  `~/Descargas/gl-19-3-2/`, fuera del repositorio: siete escenarios a
  1280 × 900 y 375 × 812, sin desplazamiento horizontal de la página y con
  los controles medidos de al menos 44 px.
- **Entorno:** base descartable `growth_log_gl19_capturas` con datos
  ficticios, servidor aparte y Chrome 158.0.8127.36 sin interfaz con
  perfiles nuevos. La primera corrida cortaba la sección «Compartir» y se
  repitió con capturas de página completa.
- **Limpieza:** servidor detenido y base, contraseñas temporales y
  perfiles eliminados; la base de desarrollo y el repositorio no
  cambiaron.
- **Tarea 3.2:** sin marcar, a la espera del veredicto de Pablo.
