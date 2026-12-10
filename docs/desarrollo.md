# Desarrollo local de Growth Log

Guía para preparar el entorno desde un clon del repositorio. Cada comando
está pensado para ejecutarse tal como está escrito, desde la raíz del
proyecto, en una terminal `bash` o `zsh`. Se comprobó en Linux; los
comandos evitan diferencias conocidas con macOS, pero allí no están
comprobados. Ticket de origen: [GL-01](tickets/GL-01-base-producto.md).

**Para revisar la entrega**, el camino corto (instalar, preparar datos y
contraseña ficticia, iniciar la aplicación y correr las pruebas en
navegador) está en el README, en
[«Cómo revisar esta entrega»](../README.md#cómo-revisar-esta-entrega). Esta
guía explica cada paso en orden:

| Paso | Sección |
|---|---|
| Clonar la rama de la entrega | 0 |
| Ruby, Docker, Chrome | Prerrequisitos |
| Gemas | 1 |
| Variables locales (`.env`) | 2 |
| PostgreSQL en Docker | 3 |
| Bases de desarrollo y de test | 4 |
| Datos ficticios y contraseña de una cuenta | 4c |
| Pruebas, incluidas las de navegador | 5 |
| Verificación completa (`bin/ci`) | 6 |
| Servidor | 7 |
| Qué se ve en la aplicación | 8 a 11 |
| Tarea de datos demo para Render (GL-10, desplegada) | 12 |

## 0. Clonar la rama de la entrega

```sh
git clone --branch feature/entrega-final-pp https://github.com/pablo-wpify/growth-log-ai4devs.git
cd growth-log-ai4devs
```

La rama por defecto del repositorio es la de la entrega 1, que solo tiene
documentación: hay que clonar o cambiar a `feature/entrega-final-pp`, la
rama de la entrega final y la que despliega Render. La de la entrega 2
(`feature/entrega-2-pp`) queda como referencia histórica.

## Prerrequisitos

- Ruby 4.0.10. El repositorio declara la versión en `.tool-versions` (lo
  lee [asdf](https://asdf-vm.com/)) y en `.ruby-version` (lo leen el
  `Gemfile`, el CI y otros gestores de versiones); las dos deben coincidir.
  La guía se probó con asdf; con otro gestor que lea `.ruby-version`
  debería funcionar igual, pero no está comprobado. No hace falta cambiar
  la configuración global de asdf.
- Docker, para el PostgreSQL 18.6 local.
- `openssl`, para generar la contraseña local.
- Acceso a internet la primera vez: instalación de gemas, base de avisos
  de seguridad y el `chromedriver` que descarga Selenium Manager.
- Google Chrome, para las pruebas en navegador (sección 5).
- No hace falta Node: la aplicación usa importmap.

Comprobá la versión de Ruby:

```sh
ruby -v
```

Debe mostrar `ruby 4.0.10`. Si muestra otra, revisá que asdf esté activo en
la terminal y que no haya variables como `ASDF_RUBY_VERSION`,
`RBENV_VERSION` o `rvm_ruby_string` forzando otra versión.

## 1. Dependencias

```sh
bundle install
```

## 2. Variables locales

Las variables de conexión viven en `.env`, que Git ignora. El repositorio
solo versiona la plantilla `.env.example`, sin secretos.

```sh
cp .env.example .env
sed -i.bak "s/^DATABASE_PASSWORD=.*/DATABASE_PASSWORD=$(openssl rand -hex 24)/" .env && rm .env.bak
chmod 600 .env
```

`sed -i.bak` funciona igual con el `sed` de GNU (Linux) y con el de BSD
(macOS); el `rm` borra la copia que deja. También se puede editar `.env` a
mano y poner como `DATABASE_PASSWORD` una cadena aleatoria larga.

| Variable | Para qué sirve |
|---|---|
| `DATABASE_HOST` | host de PostgreSQL; `127.0.0.1` |
| `DATABASE_PORT` | puerto local publicado por el contenedor; `55440` por defecto |
| `DATABASE_USERNAME` | usuario de PostgreSQL; `growth_log` |
| `DATABASE_PASSWORD` | contraseña local generada; nunca se versiona |
| `GROWTH_LOG_PG_CONTAINER` | nombre del contenedor; `growthlog-pg` |
| `GROWTH_LOG_PG_VOLUME` | volumen de datos; `growthlog-pgdata` |
| `GROWTH_LOG_INVITATION_DOMAINS` | dominios permitidos para invitar, separados por comas (sección 13); en local, `example.test` |
| `GROWTH_LOG_MAIL_FROM` | remitente del correo de invitación; opcional en local. En producción, secreta en Render: la misma cuenta de Google Workspace que autorizó el token OAuth, o un alias suyo de «Enviar como» (GL-22) |
| `GROWTH_LOG_GMAIL_CLIENT_ID` | solo producción, secreta en Render: ID del cliente OAuth 2.0 de Google Cloud (GL-22) |
| `GROWTH_LOG_GMAIL_CLIENT_SECRET` | solo producción, secreta en Render: secreto de ese cliente OAuth (GL-22); nunca se versiona ni se muestra |
| `GROWTH_LOG_GMAIL_REFRESH_TOKEN` | solo producción, secreta en Render: token de actualización con solo el permiso `gmail.send`, emitido para la cuenta remitente (GL-22); nunca se versiona ni se muestra |
| `RENDER_EXTERNAL_HOSTNAME` | solo producción; la define Render en el servicio web, no se carga a mano: host `onrender.com` de los enlaces del correo (GL-22) |

Si el puerto `55440` está ocupado, cambiá `DATABASE_PORT` en `.env` antes de
crear el contenedor.

Cargá las variables en **cada terminal** antes de usar Rails o Docker:

```sh
set -a; . ./.env; set +a
```

## 3. PostgreSQL 18.6

Crear el contenedor la primera vez. La contraseña se pasa por variables de
entorno, no en la línea de comandos, y el puerto se publica solo en
`127.0.0.1`:

```sh
POSTGRES_USER="$DATABASE_USERNAME" POSTGRES_PASSWORD="$DATABASE_PASSWORD" docker run -d --name "$GROWTH_LOG_PG_CONTAINER" -e POSTGRES_USER -e POSTGRES_PASSWORD -v "$GROWTH_LOG_PG_VOLUME:/var/lib/postgresql" -p "127.0.0.1:$DATABASE_PORT:5432" postgres:18.6
```

Esperar a que acepte conexiones:

```sh
until docker exec "$GROWTH_LOG_PG_CONTAINER" pg_isready -q; do sleep 1; done
```

En sesiones siguientes, si el contenedor está detenido:

```sh
docker start "$GROWTH_LOG_PG_CONTAINER"
```

Para detenerlo sin perder datos:

```sh
docker stop "$GROWTH_LOG_PG_CONTAINER"
```

## 4. Bases de datos

```sh
bin/rails db:prepare
RAILS_ENV=test bin/rails db:prepare
```

Crean o actualizan `growth_log_development` y `growth_log_test`. Se pueden
repetir. Los seeds solo crean datos en desarrollo.

## 4b. Administrador inicial

Las cuentas no se registran solas: no hay registro público. La primera
cuenta administradora se crea con una tarea que pide la contraseña dos
veces **sin mostrarla**. El correo y el nombre se pueden pasar como
variables o se piden en la terminal:

```sh
EMAIL=ana.admin@example.test NOMBRE="Ana Admin" bin/rails growth_log:crear_administrador
```

- La contraseña necesita al menos 15 caracteres y como máximo 72 bytes,
  sin reglas de composición.
- La tarea se niega si ya existe un administrador activo, y dos
  ejecuciones simultáneas crean uno solo.
- La contraseña nunca se pasa por argumentos ni por variables de entorno.
  Sin terminal, se lee de la entrada estándar (útil para automatizar).
- Usá datos ficticios en desarrollo. Las cuentas de líderes ficticias se
  preparan con la tarea del paso 4c; las invitaciones (GL-04) están
  diferidas. Ver el [plan de la entrega 2](plan-entrega-2.md).

Para iniciar sesión, levantá el servidor (paso 7) y entrá en
`http://localhost:3000`: sin sesión, cualquier página lleva a
«Iniciar sesión». La sesión vence tras 2 horas sin actividad y a las 12
horas como máximo.

**Límites de intentos.** 10 intentos por IP cada 3 minutos y 5 intentos
fallidos por correo cada 15 minutos. Los contadores se guardan en la tabla
`login_attempt_counters` de la misma base, compartida por todos los
procesos; no hace falta configurar nada más. Si en desarrollo te bloqueás,
esperá a que venza la ventana o vaciá la tabla:

```sh
bin/rails runner 'LoginAttemptCounter.delete_all'
```

## 4c. Datos ficticios de desarrollo

Para recorrer la aplicación con varios líderes hay un conjunto fijo de
cuentas, personas y asignaciones ficticias (dominio `ficticio.example.test`;
detalle en el [ticket GL-08](tickets/GL-08-datos-ficticios.md)). Se prepara
con una tarea explícita; los seeds, las migraciones y el arranque **no** lo
crean.

```sh
bin/rails growth_log:datos_ficticios
```

- Solo funciona con `RAILS_ENV=development`; en otro entorno termina con
  error sin consultar la base.
- Se puede repetir: crea solo lo que falta y **nunca** modifica, reactiva ni
  borra registros. Si cambiaste a mano una cuenta, una persona o una
  asignación del conjunto, el cambio se conserva.
- Reconoce como propios solo los registros que marcó en
  `sample_data_records`. Si ya existe una cuenta con uno de sus correos que
  la tarea no creó, termina con un conflicto y no escribe nada: no adopta
  esa cuenta. Resolvelo a mano; la tarea no repara ni borra.
- Las cuentas se crean con una contraseña aleatoria que no se guarda ni se
  muestra. Eso **no** las deshabilita: quedan activas (salvo Delia Inactiva)
  y solo admitirían esa contraseña, que nadie conoce.
- Ninguna es administradora: la administradora se crea con el paso 4b.

Para usar una cuenta ficticia, establecé su contraseña en tu terminal. Se
pide dos veces **sin eco**; nunca se pasa por argumentos ni variables de
entorno, y no aparece en la salida:

```sh
EMAIL=elena.boceto@ficticio.example.test bin/rails growth_log:contrasena_ficticia
```

- Solo para cuentas del conjunto ficticio y solo en desarrollo; se niega
  para la administradora y cualquier otra cuenta.
- Cierra todas las sesiones abiertas de esa cuenta.
- No reactiva cuentas: Delia Inactiva sigue sin poder iniciar sesión.

## 5. Pruebas

```sh
bundle exec rspec
```

Es la única suite: no hay directorio `test/`.

**Pruebas en navegador (GL-09, P-4).** `spec/system/` tiene pruebas de
sistema de RSpec con Capybara y `selenium-webdriver`, en Chrome sin
interfaz: el recorrido núcleo de un líder y la rama negativa de otro líder
de la misma persona. Corren con el mismo comando y también solas:

```sh
bundle exec rspec spec/system
```

Requieren Google Chrome instalado. La primera vez, Selenium Manager
descarga el `chromedriver` que corresponde a la versión de Chrome y lo
guarda en `~/.cache/selenium`. Si una prueba en navegador falla, la
captura de pantalla queda en `tmp/screenshots/`.

## 6. Análisis y verificación completa

Actualizá antes la base de avisos de seguridad: `bin/bundler-audit` audita
contra una copia local y no la actualiza solo.

```sh
bin/bundler-audit update
bin/ci
```

`bin/ci` ejecuta, en orden: preparación, RuboCop, `bundler-audit`, auditoría
de importmap, Brakeman, preparación de la base de test y RSpec. Termina con
código 0 solo si todo pasa. La preparación (`bin/setup --skip-server`) corre
`db:prepare` en **desarrollo**: aplica las migraciones pendientes a esa base.
Después ejecuta `bin/rails log:clear tmp:clear`: **vacía `log/development.log`
y `log/test.log`** y borra el contenido de `tmp/cache`, `tmp/sockets`,
`tmp/screenshots` y `tmp/storage`. Si hace falta conservar algún log (por
ejemplo, como evidencia), copialo antes de correr `bin/ci`.
Las pruebas usan solo la base de test. GitHub Actions ejecuta las mismas comprobaciones
(`.github/workflows/ci.yml`).

`bin/brakeman` se ejecuta con `--ensure-latest`: si se publica una versión
nueva de Brakeman, el análisis falla hasta actualizar la gema.

## 7. Servidor y ruta de salud

```sh
bin/rails server
```

En otra terminal:

```sh
curl -i http://localhost:3000/up
```

Debe responder `HTTP/1.1 200 OK`.

## 8. Navegación: «Personas» y ficha (GL-05)

Con sesión, la página de inicio es «Personas» (`/` y `/personas`). La
cabecera muestra «Growth Log», el enlace «Personas», la cuenta y «Cerrar
sesión»; no aparece en el inicio de sesión.

- **Listado:** las personas activas con una asignación activa de la cuenta,
  ordenadas por nombre, con «rol · equipo». Sin personas asignadas, un
  mensaje lo explica. Ser administradora no agrega personas.
- **Ficha** (`/personas/:id`): nombre, rol y equipo («Sin rol indicado» o
  «Sin equipo indicado» si falta uno) y «← Volver a Personas». No muestra a
  los otros líderes de la persona.
- Una persona fuera del alcance responde 404, igual que una inexistente,
  también por URL directa.

Con los datos ficticios (4c), qué ve cada cuenta:

| Cuenta | Listado | Ejemplo de 404 |
|---|---|---|
| Elena Boceto | Ada Ejemplo, Bruno Ejemplo (Darío está inactivo) | ficha de Carla Ejemplo |
| Tomás Borrador | Ada Ejemplo, Carla Ejemplo | ficha de Bruno Ejemplo |
| Inés Muestra | estado vacío | cualquier ficha |
| Raúl Pasado | estado vacío (su asignación terminó) | ficha de Bruno Ejemplo |
| Administradora (4b) | estado vacío, salvo que tenga asignaciones | cualquier ficha sin asignación |

La presentación de estas pantallas se comprobó a mano en GL-05 (E10, con
los pasos del
[diseño de GL-05](../openspec/changes/archive/2026-11-07-gl-05-personas/design.md#comprobación-en-navegador-manual-no-automatizada)).
Desde GL-09, el recorrido completo tiene además pruebas automatizadas en
navegador (sección 11).

## 9. Captura rápida, completar y marcar como lista (GL-06)

Desde la ficha de una persona asignada:

1. **«Captura rápida»** abre una página propia
   (`/personas/:id/entradas/nueva`, P-22) que pide solo «¿Qué pasó?». La
   fecha del hecho es hoy en `America/Argentina/Buenos_Aires` (P-23). Al
   guardar, vuelve a la ficha con el aviso «Guardamos tu borrador. Solo vos
   podés verlo.».
2. La ficha muestra la **«Vista cronológica»** de las entradas propias
   (GL-07; ver la sección 10). Cada fila lleva al detalle
   (`/entradas/:id`).
3. En el detalle, **«Editar»** completa fecha, contexto, señal, dimensión,
   evidencia, impacto y confianza; la entrada sigue como borrador.
4. **«Marcar como lista»** exige dimensión y señal (P-3); si falta alguna,
   dice cuál. Una entrada lista sigue privada: los estados dicen «solo
   vos». Repetirlo sobre una entrada ya lista no cambia nada (P-25).

Las entradas son siempre privadas de su autor: otro líder de la misma
persona, un líder sin asignación y una administradora reciben 404 por URL
directa. Si termina la asignación o la persona queda inactiva, el autor
sigue leyendo sus entradas por URL directa, sin enlace a la ficha ni
escritura (P-24). El texto no aparece en los logs de la petición ni en los
de las consultas (`filter_parameters`).

Los datos ficticios (4c) no traen entradas: se crean a mano. La
comprobación manual (F17) está en el
[diseño de GL-06](../openspec/changes/archive/2026-11-14-gl-06-captura-rapida/design.md#comprobación-en-navegador-manual-no-automatizada).

## 10. Resumen, cronología y conteo (GL-07)

Todo se lee solo de las entradas propias de la cuenta: lo de otro líder de
la misma persona no cuenta ni aparece, y ser administradora no agrega nada.

- **«Personas»:** cada fila muestra, después de «rol · equipo», cuántas
  entradas propias listas hay sobre la persona: «0 entradas listas», «1
  entrada lista», «2 entradas listas». Los borradores no cuentan (3.3).
- **«Resumen por dimensión»** en la ficha: una fila por dimensión con al
  menos una entrada lista, en el orden de la lista de P-1, con Positivos,
  A mejorar, Neutrales y Total (P-2), y la aclaración «Solo entradas
  listas. No es un puntaje: reúne evidencia para la conversación.». Sin
  entradas listas, dice «Todavía no hay entradas listas para el resumen.».
- **«Vista cronológica»** en la ficha: todas las entradas propias, también
  los borradores, por fecha del hecho de la más antigua a la más reciente
  y, en empate, la creada antes primero (P-10). Cada fila muestra la fecha,
  el estado («Lista · solo vos» o «Borrador · solo vos · fuera del
  resumen»), la señal y la dimensión si las tiene, y el comienzo del texto.

No hay filtros ni entradas compartidas: quedan diferidos (4.6, 4.7 e I4).

## 11. Recorrido núcleo en navegador (GL-09)

Las pruebas de `spec/system/core_journey_spec.rb` recorren, en Chrome sin
interfaz, lo que describen las secciones 8 a 10:

- **Recorrido núcleo:** un líder inicia sesión, elige una persona asignada,
  guarda una captura rápida, la completa con señal y dimensión, la marca
  como lista y la ve en el resumen y en la cronología.
- **Rama negativa:** otro líder asignado a la misma persona no ve la entrada
  lista ni el borrador del primero en la ficha, y por URL directa recibe la
  página 404, sin su texto.

Usan datos ficticios propios de cada prueba, no la base de desarrollo.

## 12. Datos de la demo temporal en Render (GL-10)

**Demo desplegada (15/11/2026).** GL-10 prepara el código para una demo
temporal en Render, con datos exclusivamente ficticios, y Pablo la desplegó
en dos deploys. Crear el servicio, cargar las variables y desplegar le
corresponde a Pablo y no forma parte de esta guía.
Detalle y decisiones (P-27 a P-31) en el
[ticket](tickets/GL-10-demo-temporal-render.md).

- **Tarea `bin/rails growth_log:datos_demo`:**
  - Escribe solo con `RAILS_ENV=production` y `GROWTH_LOG_DEMO_INSTANCE`
    con su valor exacto. **En local se niega siempre**, también en
    `development` y aunque la variable exista.
  - Crea dos líderes (Lucía Demo y Martín Demo) asignados a Paula Ejemplo,
    con un borrador y dos entradas listas.
  - Se niega si la base tiene registros que no son de la demo, por ejemplo
    los del conjunto de desarrollo de la sección 4c.
  - Toma la contraseña inicial de cada cuenta de una variable secreta del
    panel de Render, solo al crearla. Nunca la muestra ni cambia la de una
    cuenta existente.
- **Comandos del servicio en Render** (confirmados contra el repositorio y
  usados en los deploys del 15/11/2026):
  - Build Command: `bin/render-build.sh`.
  - Start Command: `bin/rails server`. Arranca Puma con `config/puma.rb`,
    con el puerto de `PORT`. Render fija `WEB_CONCURRENCY=1` por defecto,
    así que Puma arranca en modo cluster con un worker (ver el diseño).
  - Las variables y el orden de los dos deploys están en el
    [diseño de GL-10](../openspec/changes/archive/2026-11-15-gl-10-demo-temporal-render/design.md#9-configuración-de-render-al-implementar-con-aprobación).
- **`bin/render-build.sh`:**
  - Instala las gemas, compila los assets y migra.
  - Invoca la tarea solo si el panel tiene `GROWTH_LOG_DEMO_INSTANCE`.
  - Si un paso falla, falla el build.
- **Con cuentas reales (GL-22, 08/12/2026):** cuando la base tiene cuentas
  fuera del conjunto demo, la tarea se niega y el build falla, sin crear
  ni modificar registros. Así falló el primer deploy de `a721699`, según
  Pablo. Pablo quitó `GROWTH_LOG_DEMO_INSTANCE` de Render, y desde
  entonces el build solo migra.
- **En local**, la tarea y el script se comprueban solo con las pruebas
  (`bundle exec rspec`); no hace falta ejecutarlos a mano.

La tarea de datos ficticios de la sección 4c no cambia y sigue siendo solo
para desarrollo.

## 13. Invitaciones de cuentas (T1.2 de GL-04)

Una administradora activa invita cuentas desde «Administración» › «Cuentas»
(`/administracion/cuentas`). La cuenta queda invitada, sin contraseña, y la
persona la activa con el enlace y el código de un solo uso del correo. El
código vence a las 72 horas y sirve una sola vez.

- **Aceptación con código manual (GL-22):**
  1. El correo trae un enlace genérico, `https://<host>/invitaciones/aceptar`,
     sin el código en la ruta, la consulta ni el fragmento, y el código
     aparte, en 13 grupos de 4 caracteres.
  2. La página (GET) muestra solo el campo del código. No busca, no acepta
     ni consume invitaciones, e ignora cualquier parámetro de la consulta.
  3. La persona escribe o pega el código, con o sin guiones, en mayúsculas
     o en minúsculas. La página lo envía por POST en el cuerpo
     (`invitation_code`) y muestra el nombre y el correo de la cuenta, sin
     usar la invitación.
  4. El formulario de contraseña reenvía el código en un campo oculto, otra
     vez por POST (`/invitaciones/activar`). Al aceptar, redirige al inicio
     de sesión sin el código.
  5. Un código inexistente, usado, vencido, revocado o de un dominio
     retirado responde el mismo 404 y permite escribirlo de nuevo. El límite
     es de 10 pedidos por IP cada 3 minutos, y las respuestas llevan
     `same-origin` y `no-store`. `no-referrer` hacía que el navegador
     enviara `Origin: null` y Rails rechazara el POST por CSRF (GL-22).
- **Código:** 52 caracteres en base32 de Crockford (260 bits, no menos que
  los 256 del token anterior). La base guarda solo su SHA-256. Al leerlo se
  quitan los guiones y espacios, se pasa a minúsculas y se toman «o» como
  0 e «i» y «l» como 1.
- **Exposición en la URL y en los logs:** como el código no está en
  ninguna URL, no queda en el historial del navegador, en el `Referer`, en
  las redirecciones ni en la línea de pedido que registra un proxy. En el
  log de Rails, el parámetro `invitation_code` aparece como `[FILTERED]`
  (`config/initializers/filter_parameter_logging.rb`), y el envío del
  correo silencia el registro de Action Mailer. El código sigue en el
  cuerpo del correo, en el cuerpo de los POST y en el campo oculto de la
  página de contraseña, que se sirve con `no-store`.

- **Dominios:** `GROWTH_LOG_INVITATION_DOMAINS` en `.env`, por ejemplo
  `example.test`. Sin la variable, vacía o con una entrada inválida, la
  configuración es inválida y no se puede invitar, reenviar, corregir ni
  aceptar. `ninguno` como valor único retira todos los dominios y revoca
  para siempre las invitaciones pendientes. Después de cambiarla, reiniciá
  el servidor y abrí «Cuentas», que reconcilia la lista.
- **Qué dominios se pueden nombrar (P-114, GL-30):** cualquier dominio
  nombrado explícitamente en la lista, incluidos proveedores públicos como
  `gmail.com`. Se compara el dominio completo: `gmail.com` no permite
  `mail.gmail.com` ni `gmail.co`. Con un proveedor público, una
  administradora puede invitar a cualquier cuenta de ese proveedor.
- **Valor previsto para producción (GL-30), pendiente de que Pablo lo
  aplique en Render; no está aplicado ni comprobado:**
  `wpify.app,lidr.co,auntap.com,gmail.com`. Tiene que conservar
  `wpify.app` y `lidr.co`: si la lista guardada los pierde, la siguiente
  operación de invitación cierra sus períodos y revoca para siempre sus
  invitaciones pendientes (P-67). Revisá el valor completo antes de
  guardar; rige después del siguiente despliegue o reinicio.
- **Correo en local:** no sale de la máquina. Queda en `tmp/mails/`, un
  archivo por destinatario, con el enlace de aceptación y el código.
  `tmp/` no se versiona.
- **Producción:** habilitada con GL-22
  (`config.x.invitations.delivery_ready = true`, tarea 4.1 de
  `gl-22-correo-produccion`): ADR-8 resuelta con la API de Gmail, remitente
  y host de los enlaces por variables y, solo para GL-22, el código manual
  por POST en lugar de revisar los logs del proxy de Render (M728). El
  procedimiento en Render para la lista de dominios se documenta en la
  tarea 4.3 de `gl-04-invitaciones-cuentas`.
- **Correo de producción (GL-22):** API de Gmail con OAuth 2.0 y solo el
  permiso `gmail.send`, y enlaces por HTTPS al host del servicio,
  configurados solo con las variables de la tabla de arriba. No se usa SMTP
  ni la contraseña de la cuenta de Google. El envío está habilitado; el
  envío controlado de GL-22 (tarea 3.5) sigue pendiente. Procedimiento en
  la sección siguiente.

### Correo de producción: Google Cloud, Workspace y Render (GL-22)

Lo hace Pablo, con la cuenta de Google Workspace remitente. Ningún valor
(ID del cliente, secreto, token ni dirección) se pega en el repositorio, en
un ticket, en un prompt ni en la salida de un comando compartido.

1. **Proyecto de Google Cloud** (console.cloud.google.com), creado con la
   cuenta remitente y dentro de la organización de Workspace de su
   dominio: si el proyecto queda fuera de la organización, la pantalla de
   consentimiento no puede ser «Interna».
2. **Habilitar la API de Gmail:** «APIs y servicios › Biblioteca › Gmail
   API › Habilitar».
3. **Pantalla de consentimiento** («Google Auth Platform» o «APIs y
   servicios › Pantalla de consentimiento de OAuth»):
   - tipo de usuario **Interno**: solo cuentas de la organización pueden
     autorizar, no hace falta la verificación de Google y el token no vence
     a los 7 días, como pasa con una app externa en modo de prueba;
   - en «Acceso a los datos», agregar solo el permiso
     `https://www.googleapis.com/auth/gmail.send`.
4. **Cliente OAuth** («Clientes › Crear cliente»): tipo **Aplicación web**,
   con el URI de redireccionamiento autorizado
   `https://developers.google.com/oauthplayground`. Guardar el ID y el
   secreto solo para el paso 6.
5. **Token de actualización**, con OAuth 2.0 Playground
   (developers.google.com/oauthplayground), en una ventana privada y con
   la sesión de la cuenta remitente:
   1. engranaje › «Use your own OAuth credentials», con el ID y el secreto
      del paso 4;
   2. en «Input your own scopes», solo
      `https://www.googleapis.com/auth/gmail.send`, y «Authorize APIs»;
   3. aceptar el consentimiento con la cuenta remitente y después
      «Exchange authorization code for tokens»;
   4. copiar el token de actualización directo al paso 6 y cerrar la
      ventana. No usar «Revoke token»: invalidaría el token copiado.
6. **Render** (servicio web › «Environment»): agregar como variables
   `GROWTH_LOG_GMAIL_CLIENT_ID`, `GROWTH_LOG_GMAIL_CLIENT_SECRET`,
   `GROWTH_LOG_GMAIL_REFRESH_TOKEN`, `GROWTH_LOG_MAIL_FROM` y
   `GROWTH_LOG_INVITATION_DOMAINS` (P-67: revisar el valor completo antes
   de guardar, porque quitar un dominio por error revoca sus invitaciones
   pendientes). `RENDER_EXTERNAL_HOSTNAME` ya la define
   Render. Guardar solo con autorización de Pablo para ese paso: «Save and
   deploy» despliega.
7. **Comprobación sin envío**, en el shell del servicio o, si el plan de
   Render no tiene Shell (el gratuito no lo tiene), en local con los mismos
   valores ingresados sin eco y sin guardarlos (así se hizo en GL-22):
   - `bin/rails growth_log:correo:estado` lista cada variable como
     «presente» o «falta», sin valores, y termina con código 1 si falta
     alguna;
   - `bin/rails growth_log:correo:oauth` canjea el token y confirma que el
     permiso es solo `gmail.send`, sin enviar correo ni mostrar valores.
     Con otro permiso, o sin ese, el envío falla a propósito.

**Administración de Google Workspace** (consola de administración,
admin.google.com; lo hace una cuenta administradora del dominio):

- «Seguridad › Acceso y control de datos › Controles de API»: si los
  servicios de Google están restringidos o las apps no configuradas están
  bloqueadas, marcar como **de confianza** el ID del cliente del paso 4 en
  «Administrar el acceso de apps de terceros», o habilitar «Confiar en las
  apps internas que son propiedad del dominio». Sin eso, el consentimiento
  del paso 5 falla con un aviso de app bloqueada.
- La API de Gmail tiene que estar habilitada para la unidad organizativa de
  la cuenta remitente.

**Vida del token:** Google revoca un token con permisos de Gmail cuando la
cuenta cambia la contraseña, cuando se quita el acceso de la app en la
cuenta («Seguridad › Apps de terceros») o cuando el token pasa seis meses
sin usarse. En ese caso, repetir los pasos 5 a 7.

## Lo que todavía no hay

Filtros y entradas compartidas, y la administración de personas y
asignaciones (T1.3 de GL-04).
Qué llega, en qué orden y qué queda diferido está en el
[plan de la entrega 2](plan-entrega-2.md).
