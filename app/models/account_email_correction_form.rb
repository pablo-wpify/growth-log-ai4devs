# Corrección del correo de una cuenta invitada (T1.2 de GL-04; P-68): la
# misma normalización, unicidad, dominio y confirmación que al invitar. Solo
# para cuentas invitadas; las activas o desactivadas no se editan (I7).
class AccountEmailCorrectionForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  SAME_EMAIL = "Es el mismo correo que ya tiene la cuenta.".freeze

  attribute :email_address, :string

  attr_reader :user

  def initialize(user:, **attributes)
    @user = user
    super(**attributes)
  end

  def email_address=(value)
    super(User.normalize_value_for(:email_address, value.to_s))
  end

  def valid?(configuration: InvitationDomains.configuration)
    errors.clear
    if email_address == user.email_address
      errors.add(:email_address, SAME_EMAIL)
    else
      AccountInvitationForm::EmailRules.validate(self, configuration: configuration, except: user)
    end
    errors.empty?
  end
end
