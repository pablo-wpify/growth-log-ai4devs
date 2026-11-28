# Datos de una invitación antes de crear la cuenta (T1.2 de GL-04; P-64,
# P-67 y P-68). Normaliza el correo como User, y comprueba el rol, el
# dominio y que el correo no tenga ya una cuenta. Si la cuenta existente
# está invitada, se ofrece reenviar su invitación.
class AccountInvitationForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  ROLES = { "leader" => "Líder", "admin" => "Administradora" }.freeze

  NO_DOMAINS = "No hay dominios permitidos para invitar: la configuración retira todos los dominios.".freeze
  INVALID_CONFIGURATION = "La configuración de dominios para invitaciones no es válida. No se puede invitar, reenviar, corregir ni aceptar invitaciones hasta corregirla.".freeze
  DOMAIN_NOT_ALLOWED = "Ese dominio no está permitido para invitaciones.".freeze
  ALREADY_EXISTS = "Ya existe una cuenta con ese correo.".freeze
  ALREADY_INVITED = "Esa cuenta ya está invitada. Podés reenviar su invitación.".freeze

  attribute :name, :string
  attribute :email_address, :string
  attribute :role, :string

  attr_reader :existing_invited_account

  def name=(value)
    super(value.to_s.strip)
  end

  def email_address=(value)
    super(User.normalize_value_for(:email_address, value.to_s))
  end

  def administrator?
    role == "admin"
  end

  def role_label
    ROLES[role]
  end

  def valid?(configuration: InvitationDomains.configuration)
    errors.clear
    @existing_invited_account = nil
    errors.add(:name, "Indicá el nombre.") if name.blank?
    errors.add(:role, "Elegí un rol de la lista.") unless ROLES.key?(role)
    EmailRules.validate(self, configuration: configuration)
    errors.empty?
  end

  # Reglas de correo compartidas con la corrección (P-68): formato, dominio
  # permitido y unicidad.
  module EmailRules
    FORMAT = /\A[^@\s]+@[^@\s]+\z/

    module_function

    def validate(form, configuration:, except: nil)
      email = form.email_address.to_s
      if email.blank? || !email.match?(FORMAT)
        form.errors.add(:email_address, "Indicá un correo válido.")
        return
      end

      if configuration.none?
        form.errors.add(:email_address, NO_DOMAINS)
      elsif configuration.invalid?
        form.errors.add(:email_address, INVALID_CONFIGURATION)
      elsif !configuration.allows?(InvitationDomains.domain_of(email))
        form.errors.add(:email_address, "#{DOMAIN_NOT_ALLOWED} Dominios permitidos: #{configuration.domains.join(", ")}.")
      end

      existing = User.where.not(id: except&.id).find_by(email_address: email)
      return unless existing

      if existing.invited? && form.respond_to?(:existing_invited_account=, true)
        form.send(:existing_invited_account=, existing)
        form.errors.add(:email_address, ALREADY_INVITED)
      else
        form.errors.add(:email_address, ALREADY_EXISTS)
      end
    end
  end

  private
    attr_writer :existing_invited_account
end
