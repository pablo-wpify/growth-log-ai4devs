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
git clone --branch feature/entrega-2-pp https://github.com/pablo-wpify/growth-log-ai4devs.git
cd growth-log-ai4devs
```

La rama por defecto del repositorio es la de la entrega 1, que solo tiene
documentación: hay que clonar o cambiar a `feature/entrega-2-pp`.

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
| `GROWTH_LOG_MAIL_FROM` | remitente del correo de invitación; opcional en local |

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
- **En local**, la tarea y el script se comprueban solo con las pruebas
  (`bundle exec rspec`); no hace falta ejecutarlos a mano.

La tarea de datos ficticios de la sección 4c no cambia y sigue siendo solo
para desarrollo.

## 13. Invitaciones de cuentas (T1.2 de GL-04)

Una administradora activa invita cuentas desde «Administración» › «Cuentas»
(`/administracion/cuentas`). La cuenta queda invitada, sin contraseña, y la
persona la activa con el enlace del correo (`/invitaciones/aceptar`), que
vence a las 72 horas y sirve una sola vez.

- **Dominios:** `GROWTH_LOG_INVITATION_DOMAINS` en `.env`, por ejemplo
  `example.test`. Sin la variable, vacía o con una entrada inválida, la
  configuración es inválida y no se puede invitar, reenviar, corregir ni
  aceptar. `ninguno` como valor único retira todos los dominios y revoca
  para siempre las invitaciones pendientes. Después de cambiarla, reiniciá
  el servidor y abrí «Cuentas», que reconcilia la lista.
- **Correo en local:** no sale de la máquina. Queda en `tmp/mails/`, un
  archivo por destinatario, con el enlace de aceptación. `tmp/` no se
  versiona.
- **Producción:** bloqueada (`config.x.invitations.delivery_ready = false`)
  hasta resolver ADR-8, configurar el remitente y el dominio de los enlaces,
  y revisar los logs del proxy de Render (tareas 4.3 y 4.4 de
  `gl-04-invitaciones-cuentas`). El procedimiento en Render para la lista de
  dominios se documenta en la tarea 4.3.

## Lo que todavía no hay

Filtros y entradas compartidas, y la administración de personas y
asignaciones (T1.3 de GL-04).
Qué llega, en qué orden y qué queda diferido está en el
[plan de la entrega 2](plan-entrega-2.md).
