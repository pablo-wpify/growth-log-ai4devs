# M444. Conflicto de GL-08 aprobado y capturas de T1.2 de GL-04

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | decisión de Pablo y verificación visual (tarea 3.2 de T1.2) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `a67e694aefe571462dcd556a635fb1a35e4b859b88e56a3da3e54634eb5ffc08` |
| Fecha y hora (UTC) | 2026-11-28 17:08:54 |

## Texto original

````text
Apruebo conservar el comportamiento de GL-08: si Delia ya está desactivada y falta su asignación, el sembrado informa un conflicto y no escribe nada. No debe reactivarla ni crear una asignación nueva. Si la cuenta sigue desactivada y la asignación ya existe, una ejecución normal debe conservarla sin cambios.

Primero registrá esta decisión en la documentación de GL-04 y en los índices de prompts, siguiendo la numeración por posición. Usá el texto literal disponible y verificá su SHA-256; no inventes una transcripción.

Después prepará la evidencia visual de T1.2 para la tarea 3.2:
- Leé esa tarea y capturá los estados y tamaños de pantalla que especifica.
- Usá exclusivamente datos ficticios y direcciones bajo example.test. No envíes invitaciones reales.
- Si necesitás configurar el servidor local, no muestres ni registres valores de `.env`.
- El servidor actual puede haber cargado Puma 8.0.3: verificá qué proceso está ejecutándose y reinicialo de forma segura si hace falta para usar las dependencias actuales.
- Guardá las capturas en la ubicación indicada por la tarea y dejalas listas para que Pablo las revise.
- No marques la 3.2 como completa: queda pendiente mi conformidad visual.

No implementes T1.3, no despliegues y no archives. No hagas stage, commit ni push. Conservá los cambios previos y al final informá el registro creado, las capturas y su ubicación, los estados verificados y Git.
````

## Resultado registrado

- **Registro:** este pedido es M444 por posición. El texto se verificó
  contra la transcripción, y el SHA-256 se recalculó desde el archivo y
  coincide.
- **Decisión registrada:** el conflicto de GL-08, en el diseño de T1.2, el
  ticket, el plan, este índice y `prompts.md`.
  - Si la cuenta desactivada del conjunto ya existe y falta su asignación,
    la tarea informa el conflicto y no escribe nada.
  - Si la asignación existe, una ejecución normal la conserva.
  - Se corrieron las tres pruebas que lo cubren: 3 ejemplos, 0 fallas.
- **Servidor local:** el proceso de 127.0.0.1:3000 usaba puma 8.0.3 desde
  el 21/11. Se detuvo y se reinició con el mismo comando: ahora corre
  puma 8.0.4 y `/up` responde 200. No se mostraron valores de `.env`.
- **Capturas de la tarea 3.2:**
  - 12 capturas de página completa a 1280 y 375 px, en
    `~/Descargas/gl-04-t1-2-implementacion/capturas/`, con
    `mediciones.md`;
  - estados: listado de cuentas, formulario de invitar, confirmación,
    correo capturado, aceptar y enlace inválido;
  - entorno de pruebas, datos ficticios en example.test, sin envíos;
  - en todas, sin desplazamiento horizontal, y los controles miden al
    menos 44 px.
- **Defectos de M442 que mostraron las capturas,** corregidos con pruebas
  de sistema escritas primero:
  - Turbo Drive no mostraba la confirmación previa;
  - el texto de la acción principal era oscuro sobre el terracota;
  - a 375 px, la cabecera de una administradora ocupaba tres filas, con el
    texto superpuesto.
- **Verificación:** `bin/ci` en código 0, con 568 ejemplos y 0 fallas;
  `openspec validate --all --strict`, 23 de 23.
- **Tareas:** la 3.2 sigue abierta, a la espera de la conformidad visual
  de Pablo.
- **Sin hacer:**
  - no se implementó T1.3 y no hubo despliegue ni archivo;
  - sin stage, commit ni push;
  - M403, M427 y `.claude/` no se tocaron.
