class User < ApplicationRecord
  PASSWORD_MIN_LENGTH = 15
  PASSWORD_MAX_BYTES = 72 # límite de bcrypt

  # T1.2 de GL-04 (P-65): una cuenta invitada existe sin contraseña, así que
  # las validaciones de has_secure_password se reemplazan por las propias.
  # Conservan la política de GL-02: contraseña obligatoria al crear por un
  # procedimiento interno, mínimo de 15 caracteres y máximo de 72 bytes.
  has_secure_password validations: false
  has_many :sessions, dependent: :destroy
  has_many :assignments, foreign_key: :leader_id, inverse_of: :leader, dependent: :restrict_with_exception
  has_many :authored_feedback_entries, class_name: "FeedbackEntry", foreign_key: :author_id,
    inverse_of: :author, dependent: :restrict_with_exception
  # Las invitaciones no se borran (M440): la cuenta tampoco, mientras tenga.
  has_many :invitations, dependent: :restrict_with_exception
  has_many :issued_invitations, class_name: "Invitation", foreign_key: :invited_by_id,
    inverse_of: :invited_by, dependent: :restrict_with_exception

  normalizes :email_address, with: ->(email) { email.strip.downcase }

  validates :email_address, presence: true, uniqueness: true
  validates :name, presence: true
  validates :password, presence: true, on: :create, unless: :creating_invited_account?
  validates :password, presence: { message: "Elegí una contraseña." }, on: :invitation_acceptance
  validates :password, length: { minimum: PASSWORD_MIN_LENGTH, message: "Usá al menos %{count} caracteres." }, allow_nil: true
  validates :password, confirmation: { message: "Las contraseñas no coinciden." }, allow_nil: true
  validate :password_within_bcrypt_limit

  # Activa: con contraseña y sin desactivación (P-65). Una cuenta invitada
  # no está activa: no inicia sesión ni se asigna (P-73).
  scope :active, -> { where(deactivated_at: nil).where.not(password_digest: nil) }
  scope :invited, -> { where(deactivated_at: nil, password_digest: nil) }

  attr_accessor :creating_invited_account
  alias_method :creating_invited_account?, :creating_invited_account

  # Crea la cuenta invitada, sin contraseña (P-64 y P-65). La invitación la
  # emite AccountInvitations.
  def self.create_invited!(email_address:, name:, admin:)
    create!(email_address: email_address, name: name, admin: admin, creating_invited_account: true)
  end

  def active?
    password_digest.present? && deactivated_at.nil?
  end

  def invited?
    password_digest.nil? && deactivated_at.nil?
  end

  def account_status
    return :deactivated if deactivated_at
    return :invited if password_digest.nil?

    :active
  end

  private
    def password_within_bcrypt_limit
      return if password.nil? || password.bytesize <= PASSWORD_MAX_BYTES

      errors.add(:password, "La contraseña es demasiado larga: el máximo es de #{PASSWORD_MAX_BYTES} bytes.")
    end
end
