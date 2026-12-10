# Tasks

Documentación SDD y actualización dirigida pedidas por Pablo el
10/12/2026, en el mismo pedido. Publicación en un commit propio
autorizada por Pablo el mismo día. Sin deploy ni archivo.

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

- [ ] 3.1 Commit y push; CI remoto con enlace y SHA. Autorizado por Pablo el 10/12/2026; queda abierta hasta conocer el resultado del CI remoto
- [ ] 3.2 Archivo del cambio, después del CI remoto en verde y con autorización de Pablo
