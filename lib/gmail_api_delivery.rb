require "base64"
require "json"
require "net/http"
require "uri"

# Forma de envío de Action Mailer por la API de Gmail con OAuth 2.0 (GL-22;
# ADR-8). Canjea el token de actualización por uno de acceso y envía el
# mensaje armado por Action Mailer con `users.messages.send`.
#
# - Permiso mínimo: el token MUST tener solo `gmail.send`; con cualquier
#   otro permiso, o sin ese, no se envía.
# - Secretos: los tokens y el secreto del cliente nunca van a los mensajes
#   de error ni al log. Un error informa solo el paso, el código HTTP y el
#   código de error de Google.
# - Sin reintentos: un fallo se propaga, y `AccountInvitations` revoca la
#   invitación e informa el error (P-71).
class GmailApiDelivery
  SCOPE = "https://www.googleapis.com/auth/gmail.send".freeze
  TOKEN_URI = URI("https://oauth2.googleapis.com/token").freeze
  SEND_URI = URI("https://gmail.googleapis.com/gmail/v1/users/me/messages/send").freeze
  CREDENTIALS = %i[client_id client_secret refresh_token].freeze

  class Error < StandardError; end

  attr_reader :settings

  def initialize(settings)
    @settings = settings.to_h
  end

  # Action Mailer la llama con el `Mail::Message` ya armado.
  def deliver!(mail)
    request = Net::HTTP::Post.new(SEND_URI)
    request["Authorization"] = "Bearer #{token.fetch("access_token")}"
    request["Content-Type"] = "application/json"
    request.body = JSON.generate(raw: Base64.urlsafe_encode64(mail.encoded, padding: false))
    response = perform(SEND_URI, request)
    raise Error, failure("envío", response) unless response.is_a?(Net::HTTPSuccess)

    response
  end

  def granted_scopes
    token.fetch("scope").split
  end

  private

  def token
    absent = CREDENTIALS.select { |name| settings[name].to_s.strip.empty? }
    raise Error, "faltan credenciales OAuth: #{absent.join(", ")}" if absent.any?

    request = Net::HTTP::Post.new(TOKEN_URI)
    request.set_form_data(
      grant_type: "refresh_token",
      client_id: settings[:client_id],
      client_secret: settings[:client_secret],
      refresh_token: settings[:refresh_token]
    )
    response = perform(TOKEN_URI, request)
    raise Error, failure("token", response) unless response.is_a?(Net::HTTPSuccess)

    body = JSON.parse(response.body)
    scopes = body["scope"].to_s.split
    raise Error, "el token debe tener solo el permiso gmail.send" unless scopes == [ SCOPE ]
    raise Error, "Google no devolvió un token de acceso" if body["access_token"].to_s.empty?

    body
  rescue JSON::ParserError
    raise Error, "respuesta de token ilegible"
  end

  # Único punto de red.
  def perform(uri, request)
    Net::HTTP.start(uri.host, uri.port, use_ssl: true,
                    open_timeout: settings.fetch(:open_timeout, 5),
                    read_timeout: settings.fetch(:read_timeout, 10)) { |http| http.request(request) }
  end

  # Solo el paso, el código HTTP y el código de error de Google
  # (`invalid_grant`, `PERMISSION_DENIED`…); nunca el cuerpo completo.
  def failure(step, response)
    code = google_error_code(response.body)
    "Gmail API (#{step}): HTTP #{response.code}#{code ? " #{code}" : ""}"
  end

  def google_error_code(body)
    error = JSON.parse(body.to_s)["error"]
    candidate = error.is_a?(Hash) ? error["status"] : error
    candidate if candidate.is_a?(String) && candidate.match?(/\A[A-Za-z_]{1,64}\z/)
  rescue JSON::ParserError
    nil
  end
end
