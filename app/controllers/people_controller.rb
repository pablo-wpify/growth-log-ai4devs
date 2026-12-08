# «Personas» y ficha del líder (GL-05). Solo lectura. Todo registro se lee
# por el alcance de PersonPolicy (GL-03): una persona fuera del alcance no se
# encuentra y responde el mismo 404 que una inexistente.
#
# Las lecturas de entradas (GL-07: resumen, cronología y conteo; GL-14:
# conteos de listas y borradores, fecha del último hecho y la decisión de
# mostrar «Registrar la primera») parten siempre del alcance de entradas
# (las propias y, desde GL-19, las compartidas con la cuenta vigentes) y
# nunca del modelo.
# verify_policy_scoped ya se cumple con el alcance de personas y no
# detectaría una consulta sin alcance: la protección es esta forma de
# consulta y sus pruebas (mutaciones M1 a M4 del diseño de GL-07).
class PeopleController < ApplicationController
  include PersonPage

  def index
    authorize Person
    @people = policy_scope(Person).order(:name, :id).to_a
    @entry_stats = entry_stats_for(@people)
    load_unassigned_entries
  end

  def show
    @person = policy_scope(Person).find(params[:id])
    authorize @person
    load_person_page(@person)
  end

  private
    # GL-24 (I5, T5.1; AM-1, 4.14, PT-11; P-92 a P-94): las entradas propias
    # sobre personas cuya asignación con la cuenta terminó y no tiene otra
    # activa, desde el alcance de entradas. La vista muestra solo el nombre
    # de la persona, la fecha, el estado y el contexto recortado, con enlace
    # al detalle y nunca a la ficha. Sin asignaciones terminadas no consulta
    # entradas: los conteos siguen en una sola consulta (GL-14).
    def load_unassigned_entries
      person_ids = Assignment.where(leader: Current.user).where.not(ended_at: nil)
                             .where.not(person_id: Assignment.active.where(leader: Current.user).select(:person_id))
                             .distinct.pluck(:person_id)
      @unassigned_entries = []
      @unassigned_share_counts = {}
      return if person_ids.empty?

      @unassigned_entries = policy_scope(FeedbackEntry)
                              .where(author: Current.user, person_id: person_ids)
                              .joins(:person).includes(:person)
                              .order("people.name", :person_id, :occurred_on, :created_at, :id)
                              .to_a
      @unassigned_share_counts = FeedbackEntryShare.open_for_author
                                                   .where(feedback_entry_id: @unassigned_entries.select(&:ready?).map(&:id))
                                                   .group(:feedback_entry_id).count
    end

    EntryStats = Data.define(:ready, :drafts, :own, :last_fact_on) do
      def none? = ready.zero? && drafts.zero?
      # GL-19: «Registrar la primera» depende solo de las entradas propias;
      # una entrada recibida no lo oculta.
      def first_entry? = own.zero?
    end
    NO_ENTRIES = EntryStats.new(ready: 0, drafts: 0, own: 0, last_fact_on: nil)

    # GL-14 (P-41, P-42; 1.15): una sola consulta agregada sobre el alcance
    # de entradas. Las listas y «Último hecho» son las visibles para la
    # cuenta (propias y recibidas vigentes, GL-19); los borradores y las
    # propias, solo de la cuenta (un borrador nunca se comparte, 3.9).
    def entry_stats_for(people)
      own = ActiveRecord::Base.sanitize_sql_array([ "author_id = ?", Current.user.id ])
      rows = policy_scope(FeedbackEntry).where(person_id: people.map(&:id)).group(:person_id).pluck(
        :person_id,
        Arel.sql("COUNT(*) FILTER (WHERE status = 'ready')"),
        Arel.sql("COUNT(*) FILTER (WHERE status = 'draft' AND #{own})"),
        Arel.sql("COUNT(*) FILTER (WHERE #{own})"),
        Arel.sql("MAX(occurred_on) FILTER (WHERE status = 'ready')")
      )
      stats = rows.to_h { |person_id, ready, drafts, own_count, last| [ person_id, EntryStats.new(ready:, drafts:, own: own_count, last_fact_on: last) ] }
      stats.default = NO_ENTRIES
      stats
    end
end
