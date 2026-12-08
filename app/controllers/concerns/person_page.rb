# Datos de la ficha de una persona (GL-07): resumen y cronología y, desde
# GL-23, los nombres de los otros líderes. Los usa la
# ficha y, en GL-15, el formulario completo cuando vuelve a mostrar la ficha
# con errores de validación. Las lecturas parten siempre del alcance de
# entradas (las propias y, desde GL-19, las compartidas con la cuenta
# vigentes) y nunca del modelo.
module PersonPage
  extend ActiveSupport::Concern

  private
    def load_person_page(person)
      entries = policy_scope(FeedbackEntry).where(person: person)
      @summary = FeedbackSummary.new(entries.ready.group(:dimension, :signal).count)
      # Cronología (P-10): fecha del hecho ascendente; en empate, creación e id.
      @timeline = entries.includes(:author).order(occurred_on: :asc, created_at: :asc, id: :asc)
      # GL-19 (P-84): comparticiones abiertas de las entradas propias, para
      # «Lista · compartida con N», en una sola consulta.
      @share_counts = FeedbackEntryShare.open_for_author
                                        .where(feedback_entry_id: entries.where(author: Current.user).ready.select(:id))
                                        .group(:feedback_entry_id).count
      @other_leaders = other_leaders_of(person)
    end

    # GL-23 (T4.2, 1.18, PT-12; P-89): las demás cuentas activas con una
    # asignación activa con la persona, sin la propia, por nombre. Solo se
    # muestran sus nombres (P-91): ni correo ni entradas.
    def other_leaders_of(person)
      User.active
          .where(id: Assignment.active.where(person_id: person.id).select(:leader_id))
          .where.not(id: Current.user.id)
          .order(:name, :id)
          .pluck(:name)
    end
end
