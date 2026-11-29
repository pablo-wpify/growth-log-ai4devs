## MODIFIED Requirements

### Requirement: Fallo de inicio de sesión sin revelar la causa
Un intento con contraseña incorrecta, con un correo que no existe, con una
cuenta desactivada o con una cuenta invitada que todavía no estableció su
contraseña MUST NOT crear una sesión y SHALL responder con el mismo
estado y el mismo mensaje genérico, sin indicar cuál de los datos falló.
Este requisito trata del contenido de la respuesta, no de su tiempo.

#### Scenario: Contraseña incorrecta
- **WHEN** se envía un correo existente con una contraseña incorrecta
- **THEN** no se crea ninguna sesión y se muestra el mensaje genérico

#### Scenario: Correo desconocido
- **WHEN** se envía un correo que no corresponde a ninguna cuenta
- **THEN** no se crea ninguna sesión y se muestra el mismo mensaje genérico

#### Scenario: Cuenta desactivada
- **WHEN** una cuenta desactivada envía su correo y su contraseña correctos
- **THEN** no se crea ninguna sesión y se muestra el mismo mensaje genérico

#### Scenario: Cuenta invitada
- **WHEN** se envía el correo de una cuenta invitada que todavía no aceptó la invitación, con cualquier contraseña
- **THEN** no se crea ninguna sesión y se muestra el mismo mensaje genérico

### Requirement: Rutas del producto protegidas por defecto
Toda ruta del producto SHALL exigir una sesión válida de una cuenta activa,
también cuando se pide por URL directa. Las únicas excepciones MUST ser el
chequeo de salud, el formulario de inicio de sesión y su envío, y el
formulario y el envío de la aceptación de una invitación; cualquier
excepción nueva debe declararse.

#### Scenario: Ruta del producto sin sesión
- **WHEN** se pide sin sesión cualquier ruta del producto que no sea una excepción declarada
- **THEN** la respuesta redirige al inicio de sesión y no muestra contenido del producto

#### Scenario: Excepciones declaradas
- **WHEN** se piden sin sesión el chequeo de salud, el formulario de inicio de sesión y el formulario de aceptación de una invitación
- **THEN** responden sin exigir sesión

#### Scenario: Rechazo antes de la acción
- **WHEN** se pide sin sesión una ruta del producto que modifica estado
- **THEN** la petición se redirige al inicio de sesión antes de ejecutar la acción y no hay ningún efecto en la base

#### Scenario: Ruta nueva sin declarar
- **WHEN** se agrega una ruta y la prueba recorre todas las rutas sin sesión
- **THEN** la prueba falla si la ruta responde sin sesión y no está entre las excepciones declaradas
