# Feed «Feedback» (GL-25; I6, T6.1 y T6.2; 4.6, 4.7, 4.11, 5.1 a 5.5, 5.7,
# 5.8 y 5.10; P-95 a P-97). Solo lectura. Las entradas parten siempre del
# alcance de entradas (propias y compartidas vigentes, GL-19), así que los
# filtros solo pueden recortar lo visible. Los filtros y la página viajan en
# la consulta; la vista los aplica en un Turbo Frame, sin recargar la página.
class FeedController < ApplicationController
  PER_PAGE = 20
  STATES = { "listas" => "Listas", "borradores" => "Borradores", "todas" => "Todas" }.freeze
  DEFAULT_STATE = "listas".freeze

  def index
    authorize FeedbackEntry, :index?
    @filters = filters
    entries = filtered(policy_scope(FeedbackEntry))
    @total = entries.count
    @pages = [ (@total.to_f / PER_PAGE).ceil, 1 ].max
    @page = params[:pagina].to_i.clamp(1, @pages)
    @entries = entries.includes(:person, :author)
                      .order(occurred_on: :desc, created_at: :desc, id: :desc)
                      .offset((@page - 1) * PER_PAGE).limit(PER_PAGE).to_a
    load_row_data
  end

  private
    # Valores desconocidos se ignoran (P-95): vuelven al valor por defecto.
    def filters
      {
        estado: STATES.key?(params[:estado]) ? params[:estado] : DEFAULT_STATE,
        senal: FeedbackEntry::SIGNALS.key?(params[:senal]) ? params[:senal] : nil,
        dimension: FeedbackEntry::DIMENSIONS.key?(params[:dimension]) ? params[:dimension] : nil
      }
    end

    def filtered(scope)
      scope = case @filters[:estado]
      when "listas" then scope.ready
      # Un borrador nunca se comparte (3.9); el filtro por autor lo deja explícito (5.5).
      when "borradores" then scope.draft.where(author: Current.user)
      else scope
      end
      scope = scope.where(signal: @filters[:senal]) if @filters[:senal]
      scope = scope.where(dimension: @filters[:dimension]) if @filters[:dimension]
      scope
    end

    # «Lista · compartida con N» en una sola consulta (P-84) y, para 5.3, las
    # personas de la página que la cuenta puede abrir (alcance de GL-03).
    def load_row_data
      own_ready = @entries.select { |entry| entry.author_id == Current.user.id && entry.ready? }.map(&:id)
      @share_counts = FeedbackEntryShare.open_for_author.where(feedback_entry_id: own_ready).group(:feedback_entry_id).count
      @openable_person_ids = policy_scope(Person).where(id: @entries.map(&:person_id).uniq).pluck(:id).to_set
    end
end
