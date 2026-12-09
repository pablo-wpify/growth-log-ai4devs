## RENAMED Requirements

- FROM: `### Requirement: Dominios corporativos permitidos`
- TO: `### Requirement: Dominios permitidos`

## MODIFIED Requirements

### Requirement: Dominios permitidos
Solo SHALL invitarse correos de dominios incluidos en una lista válida: no
vacía y de dominios válidos. El valor único `ninguno` SHALL significar el
retiro intencional de todos. Ausente, vacía, solo espacios, entradas
inválidas o `ninguno` con dominios MUST tratarse como configuración
inválida. Con `ninguno` o una configuración inválida, y con un correo fuera
de la lista, MUST responderse 422 al invitar, reenviar o corregir el
correo, sin crear la cuenta ni enviar correos.

#### Scenario: Dominio fuera de la lista
- **WHEN** la lista configurada es `example.test` y una administradora invita `lara@otro.test`
- **THEN** la respuesta es 422 con el error junto al correo, y no se crea ninguna cuenta ni se envía ningún correo

#### Scenario: Retiro intencional de todos los dominios
- **WHEN** la configuración es `ninguno` y una administradora intenta invitar o reenviar
- **THEN** la respuesta es 422, no se crea ninguna cuenta ni se envía ningún correo, y el formulario informa que no hay dominios permitidos

#### Scenario: Proveedor público nombrado en la lista
- **WHEN** la lista configurada es `example.test,auntap.com,gmail.com` y una administradora invita una dirección de `auntap.com` o de `gmail.com`
- **THEN** se crea la cuenta invitada y se envía el correo; una dirección de `otro.test`, `mail.gmail.com` o `gmail.co` responde 422 sin crear la cuenta ni enviar correos
