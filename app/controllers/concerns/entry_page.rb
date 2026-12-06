# Datos del detalle de una entrada (GL-06, P-24; GL-19, P-83 a P-86). La
# entrada llega siempre desde el alcance de entradas. Para el autor: si
# todavía puede escribir, sus comparticiones abiertas y, si puede compartir,
# los destinatarios elegibles (cuentas activas con asignación activa con la
# persona, sin el autor ni quienes ya la tienen compartida). El destinatario
# solo lee: no recibe ninguno de esos datos.
module EntryPage
  extend ActiveSupport::Concern

  private
    def load_entry_page(entry)
      @entry = entry
      @own = entry.author_id == Current.user.id
      @writable = policy(entry).update?
      @open_shares = @own ? entry.shares.open_for_author.includes(:recipient).order(:created_at, :id).to_a : []
      @eligible_recipients = policy(entry).share? ? eligible_recipients(entry) : []
    end

    def eligible_recipients(entry)
      User.active
          .where(id: Assignment.active.where(person_id: entry.person_id).select(:leader_id))
          .where.not(id: entry.author_id)
          .where.not(id: entry.shares.open_for_author.select(:recipient_id))
          .order(:name, :id)
          .to_a
    end
end
