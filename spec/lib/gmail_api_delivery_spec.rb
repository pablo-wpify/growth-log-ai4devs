require "rails_helper"
require Rails.root.join("lib/gmail_api_delivery").to_s

# Envío por la API de Gmail con OAuth 2.0 (GL-22). Sin red: el único punto
# de red (`perform`) se reemplaza por respuestas ficticias. Solo valores
# ficticios y generados en la prueba.
RSpec.describe GmailApiDelivery do
  let(:client_secret) { SecureRandom.alphanumeric(24) }
  let(:refresh_token) { SecureRandom.alphanumeric(32) }
  let(:access_token) { SecureRandom.alphanumeric(32) }
  let(:settings) { { client_id: "cliente-ficticio.apps.example.test", client_secret: client_secret, refresh_token: refresh_token } }
  let(:delivery) { described_class.new(settings) }
  let(:mail) do
    Mail.new(from: "remitente@example.test", to: "lider@example.test", subject: "Invitacion ficticia", body: "Enlace ficticio")
  end
  let(:requests) { [] }

  def response(klass, code, body)
    klass.new("1.1", code, "").tap do |reply|
      reply.instance_variable_set(:@read, true)
      reply.instance_variable_set(:@body, body)
    end
  end

  def token_ok(scope: described_class::SCOPE)
    response(Net::HTTPOK, "200", JSON.generate(access_token: access_token, scope: scope, token_type: "Bearer"))
  end

  def stub_network(*replies)
    allow(delivery).to receive(:perform) do |uri, request|
      requests << [ uri, request ]
      replies.shift
    end
  end

  it "canjea el token de actualización y envía el mensaje con users.messages.send" do
    stub_network(token_ok, response(Net::HTTPOK, "200", "{\"id\":\"ficticio\"}"))

    delivery.deliver!(mail)

    token_uri, token_request = requests.first
    expect(token_uri).to eq(described_class::TOKEN_URI)
    expect(URI.decode_www_form(token_request.body).to_h).to include("grant_type" => "refresh_token", "refresh_token" => refresh_token)

    send_uri, send_request = requests.last
    expect(send_uri).to eq(described_class::SEND_URI)
    expect(send_request["Authorization"]).to eq("Bearer #{access_token}")
    raw = Base64.urlsafe_decode64(JSON.parse(send_request.body).fetch("raw"))
    expect(raw).to include("To: lider@example.test", "Subject: Invitacion ficticia")
  end

  it "no envía si el token tiene otro permiso además de gmail.send" do
    stub_network(token_ok(scope: "#{described_class::SCOPE} https://www.googleapis.com/auth/gmail.readonly"))

    expect { delivery.deliver!(mail) }.to raise_error(described_class::Error, /solo el permiso gmail.send/)
    expect(requests.size).to eq(1)
  end

  it "no llama a la red si faltan credenciales" do
    incomplete = described_class.new(settings.merge(refresh_token: " "))
    allow(incomplete).to receive(:perform)

    expect { incomplete.deliver!(mail) }.to raise_error(described_class::Error, /refresh_token/)
    expect(incomplete).not_to have_received(:perform)
  end

  it "informa el fallo del token sin incluir secretos" do
    stub_network(response(Net::HTTPBadRequest, "400",
                          JSON.generate(error: "invalid_grant", error_description: "Token #{refresh_token} vencido")))

    expect { delivery.deliver!(mail) }.to raise_error(described_class::Error) { |error|
      expect(error.message).to eq("Gmail API (token): HTTP 400 invalid_grant")
      [ client_secret, refresh_token ].each { |value| expect(error.message).not_to include(value) }
    }
  end

  it "informa el fallo del envío sin el token de acceso ni el cuerpo" do
    stub_network(token_ok, response(Net::HTTPForbidden, "403",
                                    JSON.generate(error: { code: 403, status: "PERMISSION_DENIED", message: access_token })))

    expect { delivery.deliver!(mail) }.to raise_error(described_class::Error) { |error|
      expect(error.message).to eq("Gmail API (envío): HTTP 403 PERMISSION_DENIED")
      expect(error.message).not_to include(access_token)
    }
  end

  it "devuelve los permisos concedidos sin enviar" do
    stub_network(token_ok)

    expect(delivery.granted_scopes).to eq([ described_class::SCOPE ])
    expect(requests.map(&:first)).to eq([ described_class::TOKEN_URI ])
  end
end
