# M540. Preparar la comprobación manual de GL-11 (tarea 3.3)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-11` |
| Tipo | documentación y preparación del entorno local |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `5467568049773c96b45d9ae626369fbe1de65b00110b24b5e5c2a0f513e322e0` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M540 | 2026-12-03 00:27:35 |

**Numeración:** M540, por posición en la transcripción, contando los
pedidos de Pablo después de M502 (una notificación automática de tarea no
se numera). Los pedidos entre M502 y este todavía no tienen registro
propio.

## Texto original

````text
Autorizo actualizar la documentación necesaria y preparar el entorno local para la comprobación manual de GL-11 T3.3. Pablo hará la revisión visual y dará el veredicto.

En `/home/pablo/code/ai4devs-entrega-1-pp`, verificá primero la rama `feature/entrega-final-pp` y HEAD `4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3`. Revisá `git status`, preservá los cambios existentes y no stages nada. Si la rama o el SHA no coinciden, detenete y reportalo.

Leé el plan, ticket y cambio OpenSpec de GL-11, y actualizá lo necesario:

1. En `docs/plan-entrega-final.md`, corregí todas las referencias a GL-04 T1.3 que aún dicen que faltan commit, publicación y archivo. Registrá:
   - `32a48fe40522d9eedb498ee6c44a271580c1dc38`, CI `46890045293`.
   - `4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3`, CI `46939878402`.
   Aclará que se publicaron en la rama, sin afirmar despliegue en producción.

2. Para GL-11, registrá que GL-04 cumple la dependencia de la comprobación local porque está implementado en esta rama. Mantené explícito que T1.2 sigue sin despliegue en producción por ADR-8.

3. Alineá la tarea 3.3, CA7 y la spec pertinente: «no cambiaron» significa que GL-11 no introdujo regresiones respecto del diseño vigente aprobado en GL-13/GL-15; el login comparte sus estilos actuales y captura rápida y edición conservan su presentación aprobada. Conservá el registro histórico de M244 y agregá la aclaración sin alterar decisiones históricas.

Registrá este prompt en `docs/prompts/GL-11/` siguiendo la convención y el índice existentes. No sobrescribas ni alteres registros de otras tareas.

Ejecutá `git diff --check` y `openspec validate --all --strict`.

Prepará la app local solo con datos ficticios: cargá `.env` sin mostrar sus valores, iniciá PostgreSQL, corré `bin/rails db:prepare`, cargá `growth_log:datos_ficticios`, establecé la contraseña para `elena.boceto@ficticio.example.test` sin imprimirla y levantá `bin/rails server`. No limpies ni reinicies bases existentes. Si falta una precondición o hay riesgo de afectar datos no ficticios, detenete y reportalo.

Dejá la app lista en `http://localhost:3000/session/new` para que Pablo complete la checklist. No ejecutes la revisión visual, no marques 3.3 ni las tareas de archivo como completas, y no archives. No hagas stage, commit, push, amend, reset, checkout, stash, pruebas automatizadas ni CI. No consultes GitHub. Al terminar, informá los archivos modificados, validaciones y estado del servidor, sin revelar secretos.
````

## Resultado registrado

- **Estado inicial:** rama `feature/entrega-final-pp`, HEAD
  `4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3`, stage vacío y los cambios
  previos ajenos a esta tarea sin tocar.
- **Plan** (`docs/plan-entrega-final.md`): GL-04 T1.3 figura publicada en
  esta rama en `32a48fe40522d9eedb498ee6c44a271580c1dc38`, con el CI
  46890045293 en verde, y archivada en
  `4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3`, con el CI 46939878402 en
  verde, sin despliegue en producción. El enlace al diseño de GL-04 apunta
  al cambio archivado. La fila y el próximo paso de GL-11 registran que
  las dependencias de la tarea 3.3 están cumplidas para la comprobación
  local, con T1.2 sin despliegue en producción por ADR-8.
- **GL-11:** aclaración de «no cambiaron» en la tarea 3.3, en CA7 del
  ticket y en una entrada nueva del diseño («Registro de la entrega
  final»): GL-11 no introdujo regresiones respecto del diseño vigente
  aprobado en GL-13 y GL-15. El registro de M244 y las decisiones
  históricas no cambiaron. La spec `sign-in-presentation` no necesitó
  cambios: compara el login con las pantallas internas en su estado
  vigente.
- **Validación:** `git diff --check` y `openspec validate --all --strict`
  (23 de 23) en código 0.
- **Entorno local** (solo datos ficticios):
  - PostgreSQL ya estaba en marcha;
  - `bin/rails db:prepare` en `growth_log_development`, sin migraciones
    pendientes;
  - `growth_log:datos_ficticios`: 0 creados, 17 existentes;
  - contraseña de `elena.boceto@ficticio.example.test` establecida sin
    mostrarla, generada al azar y guardada en un archivo privado fuera del
    repositorio;
  - `bin/rails server` en `http://localhost:3000`, con `/up` y
    `/session/new` respondiendo 200.
- **Sin hacer:** la comprobación visual (la hace Pablo), marcar la 3.3 o
  las tareas de archivo, archivar, stage, commit, push, pruebas ni CI.
- **Pendiente:** el veredicto de Pablo sobre la checklist; después, la
  decisión sobre las tareas 4.1 y 4.2, que remiten a
  `feature/entrega-2-pp`, y el archivo (4.4), cada paso con su
  autorización.
