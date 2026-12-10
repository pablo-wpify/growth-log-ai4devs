# Tasks

Documentación SDD y actualización dirigida pedidas por Pablo el
10/12/2026, en el mismo pedido (M913). Publicación en un commit propio
autorizada en M914 y archivo en M918. Sin deploy.

## 0. Documentación

- [x] 0.1 Comprobar que GL-31 está libre en archivos, cambios de OpenSpec, ramas e historial, y preparar el ticket. Evidencia: 10/12/2026
- [x] 0.2 Preparar la propuesta, el diseño y estas tareas, con `skip_specs: true` como GL-12, y registrar GL-31 en el plan de la entrega final

## 1. Actualización

- [x] 1.1 Registrar la línea base: `addressable` 2.9.2, su checksum, sus dependencias y la gema que la requiere; `bin/bundler-audit` en código 1 con 14 avisos. Evidencia: diseño, «Context» y «Avisos»
- [x] 1.2 Verificar las versiones disponibles y las restricciones: 2.10.0 es la mínima corregida y no cambia dependencias. Evidencia: diseño, «Context»
- [x] 1.3 Ejecutar `bundle update addressable --conservative` y revisar el diff del lockfile: solo la versión y el checksum de `addressable`, sin cambios en el `Gemfile`
- [x] 1.4 Comparar el checksum nuevo con la API de RubyGems. Evidencia: coincide para la variante `ruby`

## 2. Verificación

- [x] 2.1 Ejecutar `bin/bundler-audit update`, `bin/bundler-audit` y `bin/ci`. Evidencia: auditoría sin vulnerabilidades; `bin/ci` en código 0 (827 ejemplos, 0 fallos)
- [x] 2.2 Ejecutar `openspec validate --all --strict`
- [x] 2.3 Revisar `git diff --check`, los enlaces locales de los documentos nuevos y el diff completo

## 3. Publicación y cierre (cada paso con su autorización)

- [x] 3.1 Commit y push; CI remoto con enlace y SHA. Evidencia (M914 a M916): commit `c63903d4510886a4b9e07daa7320e5cffbe90ffb` («fix(gl-31): actualizar addressable por avisos de seguridad»), publicado con push fast-forward en `feature/entrega-final-pp` con la cuenta `pablo-wpify` (M914). CI [48441144115](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48441144115) en `success` al primer intento, con `scan_ruby`, `scan_js`, `lint` y `test` en success y 827 ejemplos y 0 fallos: la consulta de M914 no encontró la ejecución, la de M915 la encontró en curso y la de M916, terminada. M917 repitió la pregunta y se respondió sin consultar de nuevo
- [x] 3.2 Archivo del cambio, autorizado por Pablo en M918, con `openspec archive --skip-specs` porque el cambio no tiene deltas (`skip_specs: true`)
