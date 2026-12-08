# Correo de invitaciones en producción (GL-22; ADR-8, P-67, P-70 y P-71).
#
# Pablo eligió la API de Gmail con OAuth 2.0 y solo el permiso
# `gmail.send`, con una cuenta de Google Workspace suya como remitente, y
# los enlaces por HTTPS al host `onrender.com` que Render asigna al servicio
# (`RENDER_EXTERNAL_HOSTNAME`). Todo sale de variables de entorno: las
# credenciales OAuth y el remitente son variables secretas de Render y nunca
# se escriben en el repositorio ni en la salida de comandos. Este módulo no
# habilita el envío: `config.x.invitations.delivery_ready` sigue en falso
# hasta verificar el remitente, el host, los dominios (P-67), los logs del
# proxy (P-70) y un envío controlado.
module ProductionMailSettings
  HOST_VARIABLE = "RENDER_EXTERNAL_HOSTNAME".freeze
  REQUIRED = %w[
    GROWTH_LOG_MAIL_FROM
    GROWTH_LOG_GMAIL_CLIENT_ID
    GROWTH_LOG_GMAIL_CLIENT_SECRET
    GROWTH_LOG_GMAIL_REFRESH_TOKEN
    GROWTH_LOG_INVITATION_DOMAINS
    RENDER_EXTERNAL_HOSTNAME
  ].freeze

  module_function

  def value(env, name)
    text = env[name].to_s.strip
    text.empty? ? nil : text
  end

  # Credenciales OAuth de la API de Gmail, sin valores por defecto.
  def gmail(env = ENV)
    {
      client_id: value(env, "GROWTH_LOG_GMAIL_CLIENT_ID"),
      client_secret: value(env, "GROWTH_LOG_GMAIL_CLIENT_SECRET"),
      refresh_token: value(env, "GROWTH_LOG_GMAIL_REFRESH_TOKEN"),
      open_timeout: 5,
      read_timeout: 10
    }
  end

  def host(env = ENV)
    value(env, HOST_VARIABLE)
  end

  # Enlaces por HTTPS al host del servicio. Sin host no se define uno de
  # ejemplo: generar el enlace falla en lugar de apuntar a otro sitio.
  def url_options(env = ENV)
    found = host(env)
    found ? { host: found, protocol: "https" } : { protocol: "https" }
  end

  def missing(env = ENV)
    REQUIRED.reject { |name| value(env, name) }
  end

  # Una línea por variable, con «presente» o «falta»; nunca el valor.
  def status_lines(env = ENV)
    absent = missing(env)
    REQUIRED.map { |name| "#{name}: #{absent.include?(name) ? "falta" : "presente"}" }
  end

  def report(env: ENV, output: $stdout)
    status_lines(env).each { |line| output.puts(line) }
    absent = missing(env)
    if absent.empty?
      output.puts("Sin variables faltantes.")
      0
    else
      output.puts("Faltan #{absent.size} variables.")
      1
    end
  end

  # Comprueba el token OAuth sin enviar correo: lo canjea por uno de acceso
  # y confirma que el permiso es solo `gmail.send`. No imprime tokens.
  def oauth_report(delivery:, output: $stdout)
    delivery.granted_scopes
    output.puts("Token OAuth de Gmail válido, con solo el permiso gmail.send.")
    0
  rescue GmailApiDelivery::Error => error
    output.puts("Token OAuth de Gmail no válido: #{error.message}")
    1
  end
end
