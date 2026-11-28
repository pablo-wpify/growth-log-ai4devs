# Dominios corporativos permitidos para invitaciones (T1.2 de GL-04; P-67,
# M434 y M436).
#
# La lista es configuración externa de cada instalación: la variable
# GROWTH_LOG_INVITATION_DOMAINS, con dominios separados por comas. Tres
# estados (M436):
#
# 1. lista válida: no vacía y de dominios válidos; se opera normalmente;
# 2. `ninguno` como valor único: retiro intencional de todos los dominios;
# 3. configuración inválida (ausente, vacía, solo espacios, alguna entrada
#    inválida o `ninguno` mezclado): bloquea invitar, reenviar, corregir y
#    aceptar, sin reconciliar, cerrar períodos ni revocar nada.
#
# La base recuerda la última lista observada en invitation_domain_periods.
# reconcile! corre antes de cada operación de invitación, en su misma
# transacción y con un bloqueo consultivo: un dominio que salió cierra su
# período y revoca para siempre sus invitaciones pendientes; uno que entra
# o vuelve abre un período nuevo, sin revivir nada.
module InvitationDomains
  VARIABLE = "GROWTH_LOG_INVITATION_DOMAINS".freeze
  NONE = "ninguno".freeze
  LOCK_KEY = 4_702_208_004
  # Etiquetas de letras, dígitos y guiones, sin guion en los bordes, con al
  # menos un punto. Se compara el dominio completo, sin subdominios
  # implícitos.
  LABEL = /[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?/
  DOMAIN = /\A#{LABEL}(?:\.#{LABEL})+\z/

  Configuration = Data.define(:state, :domains) do
    def valid? = state == :valid
    def none? = state == :none
    def invalid? = state == :invalid

    # Si el dominio está permitido ahora. Con `ninguno` o una configuración
    # inválida, ninguno lo está.
    def allows?(domain)
      valid? && domains.include?(domain.to_s)
    end
  end

  module_function

  def configuration(raw = ENV[VARIABLE])
    entries = raw.to_s.split(",", -1).map { |entry| entry.strip.downcase.delete_prefix("@") }
    return Configuration.new(state: :invalid, domains: []) if raw.to_s.strip.empty?
    return Configuration.new(state: :none, domains: []) if entries == [ NONE ]
    return Configuration.new(state: :invalid, domains: []) unless entries.all? { |entry| entry.length <= 253 && entry.match?(DOMAIN) }

    Configuration.new(state: :valid, domains: entries.uniq)
  end

  def domain_of(email_address)
    User.normalize_value_for(:email_address, email_address.to_s).split("@", 2).last.to_s
  end

  # Compara la configuración con los períodos abiertos. Devuelve la
  # configuración leída; con una inválida no toca la base.
  def reconcile!(now: Time.current)
    current = configuration
    return current if current.invalid?

    ActiveRecord::Base.transaction do
      ActiveRecord::Base.connection.execute("SELECT pg_advisory_xact_lock(#{LOCK_KEY})")
      open_domains = InvitationDomainPeriod.open.pluck(:domain)

      (open_domains - current.domains).each do |domain|
        InvitationDomainPeriod.open.where(domain: domain).update_all(allowed_until: now)
        Invitation.pending.where(email_domain: domain)
          .update_all(revoked_at: now, revocation_reason: "dominio_retirado", updated_at: now)
      end

      (current.domains - open_domains).each do |domain|
        InvitationDomainPeriod.create!(domain: domain, allowed_from: now)
      end
    end

    current
  end

  # Doble resguardo al aceptar (M434): el dominio de la invitación tiene que
  # tener un período abierto que empezó antes de emitirla. Una invitación
  # anterior a un retiro registrado nunca se acepta.
  def acceptable?(invitation)
    InvitationDomainPeriod.open.where(domain: invitation.email_domain)
      .where(allowed_from: ..invitation.created_at).exists?
  end
end
