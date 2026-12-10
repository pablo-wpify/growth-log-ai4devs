# Growth Log

Bitácora web para que **varios líderes** registren feedback fechado y
concreto sobre las personas que acompañan, y lleguen a los 1:1 y a las
evaluaciones con evidencia acumulada en lugar de memoria. Privacidad por
defecto: lo que escribe un líder es suyo hasta que decida compartirlo.
Proyecto final de AI4Devs de Pablo Peuscovich.

**Rama para evaluar:** [`finalproject-PP`](https://github.com/pablo-wpify/growth-log-ai4devs/tree/finalproject-PP),
creada desde la rama de trabajo `feature/entrega-final-pp`. La entrega 2
quedó en `feature/entrega-2-pp` (`13d6c5a`). Sobre esa base, la entrega
final implementó el alcance previsto del MVP, y el deploy final de Render
llegó a `66247bc`, según lo informado por Pablo. I9 sigue diferido en parte:
T9.2, T9.3 y T9.4 están completadas; T9.1 sigue pendiente, y los
respaldos periódicos, su retención y el vencimiento de la base gratuita
siguen diferidos. Siguen abiertas las comprobaciones manuales en Render
de las tareas 4.2 de GL-23, GL-24, GL-25, GL-26, GL-28, GL-29 y GL-30; en
GL-30 falta además verificar la variable de dominios de invitación
([plan](docs/plan-entrega-final.md)).

**Recorrido núcleo (desde la entrega 2):**

1. iniciar sesión;
2. elegir una persona asignada;
3. capturar una observación como borrador privado;
4. completarla y marcarla como lista (sigue privada);
5. consultar el resumen por dimensión y la cronología.

**En pocas palabras:** el recorrido núcleo funciona de punta a punta desde
la entrega 2 y está cubierto por pruebas automatizadas,
incluidas dos en un navegador real, en local y en el CI. La
administración por interfaz desarrollada en esta entrega está
implementada: invitaciones, personas y asignaciones, ciclo de vida de
cuentas y revocación de comparticiones. Para la revisión local, los datos
de partida se preparan con datos ficticios. Hay una **demo temporal en
Render** con cuentas y datos de demostración ficticios (GL-10), que no
reemplaza la revisión local.

**Video de la demo.** [Ver demo](docs/demo/growth-log-demo.mp4) (MP4,
1280 × 720, sin audio, 1 min 53 s). Se grabó el 09/12/2026 en la
instalación local (`localhost:3000`) con datos ficticios, no en Render:
Elena Boceto consulta la ficha de Ada Ejemplo y una entrada privada; Tomás
Borrador ve solo la entrada que Elena le compartió y recibe un 404 al
abrir la privada por URL; Ana Admin revisa las cuentas y los metadatos de
las comparticiones.

## Cómo revisar esta entrega

**Entrega final.** Para la evaluación, usá la rama
[`finalproject-PP`](https://github.com/pablo-wpify/growth-log-ai4devs/tree/finalproject-PP),
con el formato `finalproject-[iniciales]` que pide el formulario. La rama
de trabajo de origen es `feature/entrega-final-pp`. El Typeform pide el
enlace directo a la rama. En esta rama están [README.md](README.md),
[Prompts.md](Prompts.md), la documentación y el código funcional. El
registro cronológico completo de prompts sigue en
[prompts.md](prompts.md).

**Entrega 2.** Fue la rama `feature/entrega-2-pp`, enviada por Typeform;
no requería un pull request. El despliegue es opcional: el funcionamiento
se comprueba con el CI público o en local. Además hay una demo temporal
(punto 5), que sirve el código de esta rama (último deploy confirmado:
`66247bc`).

**1. CI público.** El CI ejecuta estilo, auditorías de seguridad y la
suite completa, incluidas las pruebas en navegador.
- Entrega 2: corre en cada push a `feature/entrega-2-pp`
  ([ejecuciones](https://github.com/pablo-wpify/growth-log-ai4devs/actions/workflows/ci.yml?query=branch%3Afeature%2Fentrega-2-pp)).
  La última comprobada antes del cierre de la entrega 2 es la
  [43730489614](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43730489614), sobre `70dd83f`, en verde. El
  gate local del 15/11/2026 corrió 383 ejemplos sin fallos. La rama quedó
  en `13d6c5a`, con CI
  [44203145873](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/44203145873)
  en verde.
- Entrega final: corre en cada push a `feature/entrega-final-pp` (desde
  GL-15) y en los pull requests
  ([ejecuciones](https://github.com/pablo-wpify/growth-log-ai4devs/actions/workflows/ci.yml?query=branch%3Afeature%2Fentrega-final-pp)).
  La ejecución sobre `66247bc`, el commit desplegado, es la
  [48398270887](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48398270887),
  en verde, con 827 ejemplos.

**2. Instalar en local, desde un clon limpio.** Hace falta Ruby 4.0.10
(declarada en `.ruby-version` y `.tool-versions`), Docker para PostgreSQL
18.6 y Google Chrome para las pruebas en navegador; no hace falta Node.
Cada paso está explicado en la [guía de desarrollo](docs/desarrollo.md).

```sh
git clone --branch feature/entrega-final-pp https://github.com/pablo-wpify/growth-log-ai4devs.git
cd growth-log-ai4devs
bundle install

# Variables locales: .env no se versiona; la contraseña de la base se genera.
cp .env.example .env
sed -i.bak "s/^DATABASE_PASSWORD=.*/DATABASE_PASSWORD=$(openssl rand -hex 24)/" .env && rm .env.bak
chmod 600 .env
set -a; . ./.env; set +a

# PostgreSQL 18.6 en Docker, publicado solo en 127.0.0.1.
POSTGRES_USER="$DATABASE_USERNAME" POSTGRES_PASSWORD="$DATABASE_PASSWORD" docker run -d --name "$GROWTH_LOG_PG_CONTAINER" -e POSTGRES_USER -e POSTGRES_PASSWORD -v "$GROWTH_LOG_PG_VOLUME:/var/lib/postgresql" -p "127.0.0.1:$DATABASE_PORT:5432" postgres:18.6
until docker exec "$GROWTH_LOG_PG_CONTAINER" pg_isready -q; do sleep 1; done

bin/rails db:prepare
RAILS_ENV=test bin/rails db:prepare
```

**3. Ejecutar las pruebas.**

```sh
bundle exec rspec spec/system   # recorrido núcleo y rama negativa, en Chrome sin interfaz
bundle exec rspec               # suite completa
```

`bin/ci` agrega estilo, auditorías y Brakeman; antes conviene
`bin/bundler-audit update`. Ojo: `bin/ci` vacía `log/development.log` y
`log/test.log` (ver la [guía, sección 6](docs/desarrollo.md#6-análisis-y-verificación-completa)).

**4. Recorrido manual con datos ficticios.** El repositorio no trae
credenciales para el entorno local: no hay registro público ni contraseñas
versionadas de las cuentas de desarrollo (PP-1, AM-5). Las únicas
credenciales publicadas son las de la demo de Render (punto 5). Quien
revisa elige la contraseña de cada cuenta ficticia; se pide
dos veces sin eco, necesita al menos 15 caracteres y solo funciona en
desarrollo.

```sh
bin/rails growth_log:datos_ficticios
EMAIL=elena.boceto@ficticio.example.test bin/rails growth_log:contrasena_ficticia
EMAIL=tomas.borrador@ficticio.example.test bin/rails growth_log:contrasena_ficticia
bin/rails server
```

En `http://localhost:3000`:

1. Iniciar sesión como `elena.boceto@ficticio.example.test` y abrir «Ada
   Ejemplo» desde «Personas».
2. «Captura rápida» → escribir qué pasó → «Guardar borrador». La
   «Vista cronológica» la muestra como «Borrador · solo vos · fuera del
   resumen».
3. Abrir la entrada → «Editar» → elegir señal y dimensión → «Guardar
   cambios» → «Marcar como lista».
4. Volver a la ficha: la entrada cuenta en el «Resumen por dimensión» y la
   cronología la muestra como «Lista · solo vos».
5. «Cerrar sesión» y entrar como `tomas.borrador@ficticio.example.test`,
   que también acompaña a Ada: no ve la entrada de Elena, y la URL de esa
   entrada (`/entradas/<id>`) responde 404.

Las pruebas en navegador de GL-09 automatizan este recorrido con sus propios
datos. Con estas cuentas ficticias, la captura se comprobó a mano en GL-06
(F17, parcial); el resumen y la cronología no tienen una comprobación
manual registrada.

**5. Demo temporal en Render (opcional).** En
<https://growth-log-ai4devs.onrender.com> hay una instancia editable con
dos líderes demo asignados a la misma persona ficticia, Paula Ejemplo,
con un borrador y entradas listas de ejemplo (GL-10). Es temporal (plan
Free):
- el primer acceso tras 15 minutos sin uso puede tardar alrededor de un minuto;
- la base vence alrededor del 14/12/2026.
No reemplaza la revisión local.

- **Código desplegado:** el último deploy confirmado es `66247bc`, el
  HEAD actual de esta rama (fecha del deploy no verificada).
- **Datos:** el contenido de la demo (Lucía, Martín y Paula) es ficticio,
  pero la base no es exclusivamente ficticia: también tiene cuentas fuera
  del conjunto demo. No se verificó el contenido completo de la base.

**Aviso sobre el navegador (09/12/2026).** En la sesión de Google Chrome
que usó Claude, Chrome mostró una advertencia de seguridad de Navegación
segura al navegar por la demo; la causa no está diagnosticada. El mismo
día, Pablo inició sesión desde Brave con las tres cuentas de abajo sin
problemas. No es un bloqueo general comprobado. Si tu navegador muestra
una advertencia, no la omitas: usá la revisión local, que es la de
referencia.

**Acceso a la demo.** Son credenciales públicas de demostración:
cualquier persona que lea este README puede iniciar sesión y modificar los
datos de la demo, así que no cargues información real. Las contraseñas se
configuran como variables secretas de Render (P-29); publicarlas aquí es
la forma elegida para compartirlas con quienes evalúen (P-30). La cuenta
administradora se publica por autorización explícita de Pablo.
**Verificación: Pablo inició sesión desde Brave con las tres cuentas el
09/12/2026** (antes, el 17/11/2026, con las dos de líder).

- Inicio de sesión: <https://growth-log-ai4devs.onrender.com/session/new>
- **Líder:** `lucia.demo@ficticio.example.test` (Lucía Demo).
- **Líder:** `martin.demo@ficticio.example.test` (Martín Demo).
- **Administración:** `ppeuscovich@auntap.com`.
- Contraseña de las tres cuentas: `123456789123456789`. Es una contraseña
  ficticia de esta demo; no es la contraseña del correo.

**Recorrido sugerido en la demo.**

1. Iniciá sesión con una cuenta de demo.
2. En **Personas**, abrí **Paula Ejemplo**.
3. Revisá la vista cronológica y el resumen por dimensión. Abrí una entrada
   marcada **Lista** para ver su detalle. Con la cuenta de Lucía, observá
   que el borrador aparece identificado como tal; Martín no tiene borradores.
4. Opcional: usá **Captura rápida** para guardar una nota ficticia como
   borrador. No edites ni borres las entradas de ejemplo; la demo es
   compartida.
5. Cerrá sesión e ingresá con la cuenta de administración. En
   **Administración › Cuentas** y **Administración › Comparticiones**,
   revisá las cuentas y los metadatos de las comparticiones. Hacelo en modo
   consulta: no invites, cambies roles, desactives cuentas ni revoques una
   compartición. El contenido del feedback no se muestra en esa sección.

**Qué incluye:** el código desplegado (`66247bc`) incluye las
funcionalidades publicadas en esta rama hasta GL-30, entre ellas
invitaciones, administración por interfaz, compartir, filtros y feed. En
la demo no se comprobaron una por una; el estado de cada una está en el
[plan de la entrega final](docs/plan-entrega-final.md).

## Estado actual

Rama `feature/entrega-final-pp`. Actualizado al 17/11/2026. La entrega 2
se cerró el 15/11/2026 en `feature/entrega-2-pp`; las filas siguientes
indican en qué rama está cada cambio.

| | Qué | Evidencia |
|---|---|---|
| **Implementado y verificado** | Base del producto: Rails 8.1.4 (8.1.4.1 desde GL-01b), Ruby 4.0.9 (4.0.10 desde GL-16), PostgreSQL 18.6, RSpec, `bin/ci` y GitHub Actions; chequeo de salud `GET /up` (GL-01) | [ticket](docs/tickets/GL-01-base-producto.md) |
| | Corrección de 15 avisos de seguridad de gemas (GL-01a) | [ticket](docs/tickets/GL-01a-avisos-seguridad.md) |
| | Rails 8.1.4.1 por los 21 avisos de seguridad del 04/11/2026 (GL-01b) | [ticket](docs/tickets/GL-01b-rails-8-1-4-1.md); CI [42380986492](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/42380986492) sobre `8ae8723` |
| | Autenticación: cuentas individuales sin registro público, inicio y cierre de sesión, sesiones con vencimiento, límites de intentos, CSRF, rutas protegidas por defecto y administrador inicial por tarea (GL-02) | [ticket](docs/tickets/GL-02-autenticacion.md); CI [41557336838](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/41557336838) sobre `94e40a1` |
| | Autorización mínima: denegar por defecto, alcance por asignación y personas y asignaciones sin interfaz (GL-03). La autorización de personas por URL directa se verificó en GL-05. La de las entradas de feedback se comprueba con las pruebas automatizadas de GL-06 (matriz de privacidad por URL directa), no en este ticket; la del resumen, la cronología y el conteo, con las de GL-07 | [ticket](docs/tickets/GL-03-autorizacion-minima.md); CI [41571299236](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/41571299236) sobre `7263efd` |
| | Datos ficticios reproducibles para desarrollo (GL-08): tarea solo en `development`, sin contraseñas versionadas ni adopción de registros ajenos. **No verifica** el aislamiento del feedback: los datos ficticios no traen entradas, y ese aislamiento lo cubren las pruebas automatizadas de GL-06 | [ticket](docs/tickets/GL-08-datos-ficticios.md); CI [41621619815](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/41621619815) sobre `2bd5deb` |
| | «Personas» y ficha del líder (GL-05): listado y ficha de solo lectura con autorización por alcance y 404 por URL directa; comprobación manual en navegador (E10) del 07/11/2026, con 375 px emulados | [ticket](docs/tickets/GL-05-personas.md); CI [42398717466](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/42398717466) sobre `8d0e854` |
| **Integrado, con verificación en navegador parcial** | Captura rápida, completar y marcar como lista (GL-06): entradas de feedback privadas del autor, con lectura por autoría, escritura con asignación y persona activas y 404 por URL directa; integrado en `feature/entrega-2-pp` con el [PR #4](https://github.com/pablo-wpify/growth-log-ai4devs/pull/4) (merge commit `8c2f2ad`, 14/11/2026) y archivado como `2026-11-14-gl-06-captura-rapida`. Gate local del 14/11/2026 con 291 ejemplos. Verificado con pruebas automatizadas, gate local y CI remoto; la comprobación en navegador (F17) quedó **parcial** por decisión de Pablo (asistida por Claude Code, 375 px solo con `iframe` y la sesión vencida en el navegador solo como simulación sin cookie). PT-11: la interpretación de su rama de lectura está aclarada, pero PT-11 no está completo (compartir, revocar y reasignación fuera; listado de AM-1 pendiente) | [ticket](docs/tickets/GL-06-captura-rapida.md); CI [43609790733](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43609790733) sobre `d65a66a` (head del PR) y CI [43610547250](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43610547250) sobre el merge `8c2f2ad` |
| **Integrado** | Resumen por dimensión, vista cronológica y conteo de entradas listas en «Personas» (GL-07): solo entradas propias; el resumen y el conteo solo cuentan las listas; integrado en `feature/entrega-2-pp` con el [PR #5](https://github.com/pablo-wpify/growth-log-ai4devs/pull/5) (merge commit `b835bde`, 14/11/2026) y archivado como `2026-11-14-gl-07-resumen-cronologia`. Gate local del 14/11/2026 con 315 ejemplos. Verificado con pruebas automatizadas, mutaciones, gate local y CI remoto; el resumen y la cronología se verifican en navegador con GL-09; el conteo, no | [ticket](docs/tickets/GL-07-resumen-cronologia.md); CI [43631292881](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43631292881) sobre `8f36845` (head del PR) y CI [43632097169](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43632097169) sobre el merge `b835bde` |
| **Integrado: hito «recorrido núcleo»** | Verificación E2E del recorrido núcleo (GL-09, P-4): pruebas en navegador (Capybara y `selenium-webdriver`, Chrome sin interfaz) del recorrido de un líder (inicio de sesión, ficha, captura, completar, marcar como lista, resumen y cronología) y de la rama negativa de otro líder de la misma persona (ficha y URL directa con 404); integrado en `feature/entrega-2-pp` con el [PR #6](https://github.com/pablo-wpify/growth-log-ai4devs/pull/6) (merge commit `e0ceb4e`, 14/11/2026) y archivado como `2026-11-14-gl-09-e2e-recorrido-nucleo`. Gate local con 317 ejemplos. En verde en el CI remoto: alcanza el hito «recorrido núcleo» del plan, que **no equivale** al «primer recorrido usable» del Anexo G ni cubre lo diferido. La forma de entrega (esta rama, enviada por Typeform; deploy opcional; revisión local) la contrastó Pablo con la plataforma del curso (M208) | [ticket](docs/tickets/GL-09-e2e-recorrido-nucleo.md); CI [43634781960](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43634781960) sobre `2f192ab` (head del PR) y CI [43635205495](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43635205495) sobre el merge `e0ceb4e` |
| **Desplegado: demo temporal** | Demo temporal en Render, editable, con cuentas y datos de demostración ficticios (GL-10): tarea demo propia e idempotente en el build, con dos cuentas demo asignadas a la misma persona. La base también tiene cuentas fuera del conjunto demo, y su contenido completo no se verificó. Integrada con el [PR #7](https://github.com/pablo-wpify/growth-log-ai4devs/pull/7) (merge commit `6177aef`) y archivada como `2026-11-15-gl-10-demo-temporal-render`. Desplegada el 15/11/2026; el último deploy confirmado es `66247bc` (fecha no verificada). La comprobación manual en Render quedó **parcial**: falta el recorrido completo, la rama negativa por URL directa y la separación entre líderes, que sí cubren las pruebas automatizadas. Las contraseñas demo se configuran como variables secretas de Render (P-29) y sus credenciales se publican en este README, en [Demo temporal en Render](#cómo-revisar-esta-entrega) (P-30); el inicio de sesión con las dos cuentas de líder se verificó el 17/11/2026, y con las tres cuentas (líderes y administradora), desde Brave, el 09/12/2026. La base Free vence alrededor del 14/12/2026 | [ticket](docs/tickets/GL-10-demo-temporal-render.md); CI [43660510488](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43660510488) sobre el merge `6177aef` |
| **Desplegado y archivado** | Presentación de la página de inicio de sesión (GL-11, P-32 y P-33): etiquetas sobre los campos, ancho máximo de 24 rem, foco visible y aviso genérico accesible, sin cambios en la autenticación. Publicado en `4e5c3ef` y desplegado; verificado en la demo a 1280 y 375 px. Comprobación manual de Pablo conforme (tarea 3.3, M558) y archivado el 03/12/2026 como `2026-12-03-gl-11-presentacion-inicio-sesion`; cierre publicado en `259e6bd` ([plan](docs/plan-entrega-final.md)) | [ticket](docs/tickets/GL-11-presentacion-inicio-sesion.md); CI [43730010839](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43730010839) sobre `cad6afe` |
| **Integrado y desplegado** | `msgpack` 1.8.7 y Puma 8.0.3 por los avisos de seguridad de noviembre de 2026 (GL-12). Publicado en `cef5d80`, desplegado con Puma 8.0.3 y archivado como `2026-11-15-gl-12-avisos-msgpack-puma` | [ticket](docs/tickets/GL-12-avisos-msgpack-puma.md); CI [43730010839](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43730010839) sobre `cad6afe` |
| **Implementado, verificado y archivado (entrega final)** | Dirección visual (GL-13): paleta, tipografía alojada en la aplicación, cabecera y aviso de privacidad en la ficha, sin cambiar el comportamiento. Implementado en `c7d4165` y archivado como `2026-11-16-gl-13-direccion-visual`, con el archivo en `68f74cc`. Se mergeó en `feature/entrega-2-pp` con el [PR #8](https://github.com/pablo-wpify/growth-log-ai4devs/pull/8) (`e6fce0b`) y se retiró de esa rama con el revert `3dc4e90`: está solo en `feature/entrega-final-pp`. Está en la demo: el último deploy confirmado, `66247bc`, lo incluye | [ticket](docs/tickets/GL-13-direccion-visual.md); CI [43939186173](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43939186173) sobre `68f74cc` ([PR #9](https://github.com/pablo-wpify/growth-log-ai4devs/pull/9), cerrado sin merge) |
| **Publicado y archivado (entrega final)** | Mejoras del listado «Personas» (GL-14): conteos neutrales, «Último hecho», «Registrar la primera», búsqueda, filtro y orden en el navegador, total y aviso de privacidad. Publicado en `ca2d5da` y archivado como `2026-11-21-gl-14-mejoras-listado-personas` | [ticket](docs/tickets/GL-14-mejoras-listado-personas.md); CI [44938564609](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/44938564609) sobre `ca2d5da` |
| | Ruby 4.0.10 por la advertencia de Brakeman 8.1.1 (GL-16). Publicado en `d2c6db4` y archivado como `2026-11-21-gl-16-ruby-4-0-10` | [ticket](docs/tickets/GL-16-ruby-4-0-10.md); CI [44938564609](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/44938564609) sobre `ca2d5da` |

GL-06 registra feedback privado; GL-07 suma el resumen, la cronología y el
conteo, y GL-09 verifica el recorrido núcleo en un navegador. La
implementación del alcance del MVP previsto para esta entrega se completó
en la entrega final, salvo I9, y el deploy final de Render llegó a
`66247bc`. Quedan pendientes:
- la comprobación en Render de las tareas 4.2 de GL-23, GL-24, GL-25,
  GL-26, GL-28, GL-29 y GL-30: el deploy está registrado, pero no la
  comprobación de cada funcionalidad. En GL-30, además, no se confirmó la
  configuración de `GROWTH_LOG_INVITATION_DOMAINS` en Render;
- I9, que sigue diferido en parte: T9.2 (GL-22), T9.3 y T9.4 (GL-29) están
  completadas; **T9.1 sigue pendiente** (un CI en rojo no debe permitir un
  despliegue), y los respaldos periódicos, su retención y el vencimiento
  de la base gratuita de Render siguen diferidos.

Detalle en el [plan](docs/plan-entrega-final.md).

## Dónde está cada cosa

| Para | Ir a |
|---|---|
| Instalar y ejecutar en local | [docs/desarrollo.md](docs/desarrollo.md) |
| Secuencia y decisiones de la entrega final | [docs/plan-entrega-final.md](docs/plan-entrega-final.md) (fuente única); entrega 2 en [docs/plan-entrega-2.md](docs/plan-entrega-2.md) |
| Tickets | [docs/tickets/](docs/tickets/) |
| Requisitos vigentes (specs) | [openspec/specs/](openspec/specs/); cambios archivados en [openspec/changes/archive/](openspec/changes/archive/) |
| Decisiones del producto | [docs/decisiones/](docs/decisiones/) |
| Contexto para asistentes de IA | [CLAUDE.md](CLAUDE.md) |
| Propuesta completa del MVP (entrega 1) | [propuesta-mvp.md](propuesta-mvp.md) |
| Criterios, matriz, riesgos, ADR, mocks, prompts y plan incremental | [anexos/](anexos/) y [prompts.md](prompts.md) |

## Contenido de la entrega

Cada sección de la plantilla remite a su contenido completo. Los números y
títulos se conservan para que los enlaces de los anexos sigan funcionando.

## 0. Ficha del proyecto

| Campo | Valor |
|---|---|
| 0.1. Nombre completo | Pablo Peuscovich |
| 0.2. Nombre del proyecto | Growth Log. Proyecto personal de Pablo Peuscovich, autor de la idea. |
| 0.3. Descripción breve | Bitácora para que varios líderes registren feedback concreto sobre las personas que acompañan y lo usen en 1:1 y evaluaciones, con privacidad por defecto y compartición explícita. |
| 0.4. URL del proyecto | Demo temporal en Render, con cuentas y datos de demostración ficticios: <https://growth-log-ai4devs.onrender.com>. Las credenciales de sus dos cuentas de líder ficticias y de la cuenta administradora son públicas y están en [Cómo revisar esta entrega](#cómo-revisar-esta-entrega), punto 5 (P-30); cualquier persona puede modificar los datos de la demo. La base vence alrededor del 14/12/2026. La revisión principal sigue siendo la local: [Cómo revisar esta entrega](#cómo-revisar-esta-entrega). |
| 0.5. Repositorio | [github.com/pablo-wpify/growth-log-ai4devs](https://github.com/pablo-wpify/growth-log-ai4devs). Entrega 1: [`feature/entrega-1-pp`](https://github.com/pablo-wpify/growth-log-ai4devs/tree/feature/entrega-1-pp). Entrega 2: [`feature/entrega-2-pp`](https://github.com/pablo-wpify/growth-log-ai4devs/tree/feature/entrega-2-pp). Entrega final, rama de trabajo: [`feature/entrega-final-pp`](https://github.com/pablo-wpify/growth-log-ai4devs/tree/feature/entrega-final-pp). |

## 1. Descripción general del producto

Objetivo, usuarios, hipótesis de valor y política de privacidad PP-1 a
PP-9: [propuesta, sección 1](propuesta-mvp.md#1-descripción-general-del-producto).

### 1.1. Objetivo

[Propuesta, 1.1](propuesta-mvp.md#11-objetivo). Las hipótesis HV-1 a HV-6
siguen sin medir.

### 1.2. Características y funcionalidades principales

[Propuesta, 1.2](propuesta-mvp.md#12-características-y-funcionalidades-principales):
las cinco historias, los estados borrador, lista y compartida, y la
política completa. El recorrido núcleo de la entrega 2 está arriba.

### 1.3. Diseño y experiencia de usuario

Mocks del recorrido, con datos ficticios:
[propuesta, 1.3](propuesta-mvp.md#13-diseño-y-experiencia-de-usuario) y
[Anexo E](anexos/anexo-e-mocks.md). Pantallas implementadas (GL-05 a
GL-07): inicio de sesión; «Personas», con el conteo de entradas listas; la
ficha de la persona, con «Captura rápida», «Resumen por dimensión» y «Vista
cronológica»; la captura rápida; y el detalle, la edición y «Marcar como
lista» de una entrada. Diferidas: administración, compartir, feed y
filtros.

### 1.4. Instrucciones de instalación

[docs/desarrollo.md](docs/desarrollo.md).

## 2. Arquitectura del sistema

Monolito Rails con HTML del servidor (ADR-1), implementado como base en
GL-01. Diagrama, componentes y requisitos:
[propuesta, sección 2](propuesta-mvp.md#2-arquitectura-del-sistema).

### 2.1. Diagrama de arquitectura

[Propuesta, 2.1](propuesta-mvp.md#21-diagrama-de-arquitectura).

### 2.2. Componentes principales y stack

Implementado: Ruby 4.0.10, Rails 8.1.4.1, PostgreSQL 18.6, Hotwire con
importmap, Propshaft, Pundit para la autorización (ADR-3, GL-03), RSpec con
Capybara y `selenium-webdriver` para las pruebas en navegador (ADR-6, GL-09),
RuboCop, Brakeman y `bundler-audit`; `bcrypt` para contraseñas (ADR-2). Propuesta original:
[2.2](propuesta-mvp.md#22-componentes-principales-y-stack).

### 2.3. Estructura de ficheros

Estructura estándar de Rails, más `docs/` (guía, plan, tickets,
decisiones), `openspec/` (specs y cambios), `anexos/` y `ensayo/`
(procedencia de la base). [Propuesta, 2.3](propuesta-mvp.md#23-estructura-de-ficheros).

### 2.4. Infraestructura y despliegue

Sin despliegue productivo (ADR-7 abierta). Hay una demo temporal en
Render Free (GL-10): un servicio web que despliega
`feature/entrega-final-pp` (último deploy confirmado: `66247bc`) y una base PostgreSQL Free que vence alrededor del
14/12/2026, sin backups automáticos: hay una copia manual cifrada con su
restauración probada (T9.3, GL-29), y los respaldos periódicos siguen
diferidos. No es el despliegue de ADR-7. CI en GitHub
Actions en cada push a `feature/entrega-2-pp` y a
`feature/entrega-final-pp`, y en cada pull request.
[Propuesta, 2.4](propuesta-mvp.md#24-infraestructura-y-despliegue).

### 2.5. Seguridad

Requisitos: [propuesta, 2.5](propuesta-mvp.md#25-seguridad). Implementado y
especificado en [`authentication`](openspec/specs/authentication/spec.md),
[`user-accounts`](openspec/specs/user-accounts/spec.md),
[`initial-administrator`](openspec/specs/initial-administrator/spec.md) y
[`secrets-handling`](openspec/specs/secrets-handling/spec.md). Autorización
(GL-03): [`authorization`](openspec/specs/authorization/spec.md),
[`people`](openspec/specs/people/spec.md) y
[`assignments`](openspec/specs/assignments/spec.md). Datos ficticios de
desarrollo (GL-08): [`development-sample-data`](openspec/specs/development-sample-data/spec.md).

### 2.6. Tests

Una sola suite de RSpec (`bundle exec rspec`), ejecutada por `bin/ci` en
local y en GitHub Actions: 317 ejemplos al 14/11/2026. Incluye pruebas de
modelos, políticas y peticiones (con la matriz de privacidad por URL directa
de GL-06 y GL-07) y dos pruebas en navegador
([`spec/system/core_journey_spec.rb`](spec/system/core_journey_spec.rb),
GL-09). Los diseños de cada cambio registran mutaciones que comprueban que
las pruebas detectan fallas. Estrategia y casos de permisos PT-1 a PT-12:
[propuesta, 2.6](propuesta-mvp.md#26-tests); evidencia por ticket en el
[plan, sección 7](docs/plan-entrega-2.md#7-evidencia-del-recorrido-y-del-aislamiento-entre-líderes).

## 3. Modelo de datos

Implementado ([db/schema.rb](db/schema.rb)): `users`, `sessions` y
`login_attempt_counters` (GL-02); `people` y `assignments` (GL-03);
`sample_data_records`, marcas del conjunto ficticio (GL-08); y
`feedback_entries` (GL-06): autor, persona, fecha del hecho, contexto,
estado (`draft` o `ready`), señal, dimensión, evidencia, impacto y
confianza, con restricciones `CHECK` para los valores permitidos y para
exigir señal y dimensión en una entrada lista. La compartición (GL-19), las
invitaciones (GL-04) y el resto del modelo se sumaron en la entrega final;
el modelo conceptual está en la
[propuesta, sección 3](propuesta-mvp.md#3-modelo-de-datos).

### 3.1. Diagrama del modelo de datos

[Propuesta, 3.1](propuesta-mvp.md#31-diagrama-del-modelo-de-datos).

### 3.2. Descripción de entidades principales

[Propuesta, 3.2](propuesta-mvp.md#32-descripción-de-entidades-principales),
con las reglas que cruzan entidades.

## 4. Especificación de la API y rutas HTTP

Rutas HTML del monolito, sin API JSON:
[propuesta, sección 4](propuesta-mvp.md#4-especificación-de-la-api-y-rutas-http).
Rutas implementadas ([config/routes.rb](config/routes.rb)):

- `GET /up`: chequeo de salud;
- `GET /session/new`, `POST /session` y `DELETE /session`: inicio y cierre de sesión (GL-02);
- `GET /` y `GET /personas`: «Personas»; `GET /personas/:id`: ficha (GL-05);
- `GET /personas/:person_id/entradas/nueva` y `POST /personas/:person_id/entradas`: captura rápida (GL-06);
- `GET /entradas/:id`, `GET /entradas/:id/editar`, `PATCH /entradas/:id` y `PATCH /entradas/:id/marcar-lista`: detalle, edición y «Marcar como lista» (GL-06).

Toda ruta del producto exige sesión y autorización; un recurso fuera del
alcance responde 404, igual que uno inexistente.

## 5. Historias de usuario

H1 a H5, con sus criterios:
[propuesta, sección 5](propuesta-mvp.md#5-historias-de-usuario) y los 67
criterios en el [Anexo A](anexos/anexo-a-historias.md).

## 6. Tickets de trabajo

Tickets de la plantilla, que describen el alcance completo:
[propuesta, sección 6](propuesta-mvp.md#6-tickets-de-trabajo). Los tickets
en ejecución son los GL-xx de [docs/tickets/](docs/tickets/), en el orden
del [plan](docs/plan-entrega-2.md).

### MVP-DB-1. Modelo de administración, asignaciones, autoría y compartición (base de datos)

[Ver en la propuesta](propuesta-mvp.md#mvp-db-1-modelo-de-administración-asignaciones-autoría-y-compartición-base-de-datos).

### MVP-BE-2. Administración mínima: cuentas, personas y asignaciones (backend)

[Ver en la propuesta](propuesta-mvp.md#mvp-be-2-administración-mínima-cuentas-personas-y-asignaciones-backend).

### MVP-BE-1. Autorización de lectura, edición y compartición de entradas en el servidor (backend)

[Ver en la propuesta](propuesta-mvp.md#mvp-be-1-autorización-de-lectura-edición-y-compartición-de-entradas-en-el-servidor-backend).

### MVP-FE-1. Captura rápida accesible desde la ficha (frontend)

[Ver en la propuesta](propuesta-mvp.md#mvp-fe-1-captura-rápida-accesible-desde-la-ficha-frontend).

## 7. Pull requests

**Entrega final.** El [PR #8](https://github.com/pablo-wpify/growth-log-ai4devs/pull/8)
(GL-13) se mergeó en `feature/entrega-2-pp` con `e6fce0b`, y ese contenido
se retiró después de esa rama con el revert `3dc4e90`. El
[PR #9](https://github.com/pablo-wpify/growth-log-ai4devs/pull/9) (archivo
de GL-13) se cerró sin merge; su CI sobre `68f74cc` pasó.

**Entrega 2.** Siete pull requests contra `feature/entrega-2-pp`, todos integrados con
merge commit: [#1](https://github.com/pablo-wpify/growth-log-ai4devs/pull/1) (registro de prompts), [#2](https://github.com/pablo-wpify/growth-log-ai4devs/pull/2)
(GL-01b), [#3](https://github.com/pablo-wpify/growth-log-ai4devs/pull/3) (GL-05), [#4](https://github.com/pablo-wpify/growth-log-ai4devs/pull/4) (GL-06),
[#5](https://github.com/pablo-wpify/growth-log-ai4devs/pull/5) (GL-07), [#6](https://github.com/pablo-wpify/growth-log-ai4devs/pull/6) (GL-09) y [#7](https://github.com/pablo-wpify/growth-log-ai4devs/pull/7) (GL-10). GL-01, GL-01a, GL-02,
GL-03 y GL-08 se publicaron directamente en la rama, igual que GL-11, GL-12
y la reconciliación de GL-10 (M242). El CI se ejecuta en
cada pull request y en cada push a la rama; cada ticket registra su
ejecución.

## 8. Estado de confiabilidad

Matriz de 11 capas: [propuesta, sección 8](propuesta-mvp.md#8-estado-de-confiabilidad)
y [Anexo B](anexos/anexo-b-matriz-confiabilidad.md). Implementado hasta hoy,
todo de forma parcial respecto de la matriz:

- límite de intentos de inicio de sesión (capa 1);
- restauración probada de una copia manual cifrada de la base de Render en
  una base descartable (capa 3, T9.3 de GL-29); los respaldos periódicos,
  su retención y el vencimiento de la base gratuita siguen diferidos;
- índices de entradas por autor y por persona (capa 4);
- chequeo de salud (capa 5);
- CI en cada pull request y push (capa 6; sin despliegue productivo, solo la
  demo temporal de GL-10). **T9.1 sigue pendiente:** un CI en rojo todavía
  no impide un despliegue;
- feedback filtrado de los logs de peticiones y consultas, y errores de base
  de datos registrados sin el mensaje ni la causa original, solo en los
  logs internos (capa 8, T9.4 de GL-29; sin servicio externo de
  seguimiento de errores);
- autorización en el servidor que deniega por defecto, con consultas con
  alcance y pruebas de acceso permitido y denegado (capa 9, sin Row Level
  Security);
- autenticación, con invitaciones (GL-04 y GL-22) y desactivación de
  cuentas por interfaz (GL-26) (capa 10).

## 9. Decisiones abiertas y riesgos

Decisiones de privacidad, ADR y riesgos:
[propuesta, sección 9](propuesta-mvp.md#9-decisiones-abiertas-y-riesgos).
Las decisiones tomadas después de la entrega 1 están en
[docs/decisiones/](docs/decisiones/) y en los planes de la
[entrega 2](docs/plan-entrega-2.md) y de la
[entrega final](docs/plan-entrega-final.md).

### 9.1. Decisiones de privacidad

[Propuesta, 9.1](propuesta-mvp.md#91-decisiones-de-privacidad).

### 9.2. Decisiones de arquitectura y de producto

[Propuesta, 9.2](propuesta-mvp.md#92-decisiones-de-arquitectura-y-de-producto).
ADR-2 se decidió en GL-02; ADR-3, para GL-03 (P-5); y ADR-6, para GL-09 (P-4: pruebas de sistema de RSpec con Capybara y `selenium-webdriver`). ADR-5, ADR-7 y ADR-8 siguen abiertas.

### 9.3. Riesgos principales

[Propuesta, 9.3](propuesta-mvp.md#93-riesgos-principales) y
[Anexo C](anexos/anexo-c-riesgos-decisiones.md).

## 10. Plan de trabajo y uso de IA

Plan vigente: [plan de la entrega 2](docs/plan-entrega-2.md). Plan
incremental del MVP completo, como referencia:
[propuesta, sección 10](propuesta-mvp.md#10-plan-de-trabajo-y-uso-de-ia) y
[Anexo G](anexos/anexo-g-plan-incremental.md). Uso de IA en las dos
entregas, con los prompts clave de la entrega 2:
[prompts.md](prompts.md).
