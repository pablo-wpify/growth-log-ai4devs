# Compartir y revocar una entrada lista (GL-19; D2, PP-5, PP-9, AM-1, P-79 a
# P-87). La entrada se busca siempre en el alcance de entradas de la cuenta:
# fuera de él, o con la acción denegada, responde el mismo 404 que una
# entrada inexistente. Compartir exige ser el autor con asignación activa y
# una entrada lista; revocar, solo ser el autor.
class FeedbackEntrySharesController < ApplicationController
  include EntryPage

  CHOOSE_FROM_LIST = "Elegí un líder de la lista.".freeze

  # Un destinatario por acción (P-83), ligado a su asignación activa (P-79).
  # El destinatario sale de los elegibles, nunca solo del parámetro.
  def create
    entry = policy_scope(FeedbackEntry).includes(:person, :author).find(params[:id])
    authorize entry, :share?
    recipient = eligible_recipients(entry).find { |user| user.id.to_s == params[:recipient_id].to_s }
    return render_entry_with_error(entry) unless recipient

    assignment = Assignment.active.find_by!(leader: recipient, person: entry.person)
    begin
      # Punto de guardado propio: si el índice rechaza una compartición
      # repetida simultánea, la transacción de la petición sigue utilizable.
      FeedbackEntryShare.transaction(requires_new: true) do
        FeedbackEntryShare.create!(feedback_entry: entry, recipient: recipient, assignment: assignment, shared_by: Current.user)
      end
    rescue ActiveRecord::RecordNotUnique, ActiveRecord::RecordInvalid
      return render_entry_with_error(entry)
    end

    redirect_to feedback_entry_path(entry), notice: "Compartiste la entrada con #{recipient.name}. Puede leerla, pero no editarla."
  end

  # Revocar (P-81, P-86): sin motivo, aun sin asignación. Si ya estaba
  # revocada, vuelve al detalle sin aviso ni error.
  def revoke
    share = FeedbackEntryShare.where(feedback_entry_id: policy_scope(FeedbackEntry).select(:id)).includes(:recipient).find(params[:id])
    authorize share.feedback_entry, :revoke_share?

    if share.revoke!(by: Current.user)
      redirect_to feedback_entry_path(share.feedback_entry_id), notice: "Dejaste de compartir la entrada con #{share.recipient.name}."
    else
      redirect_to feedback_entry_path(share.feedback_entry_id)
    end
  end

  private
    def render_entry_with_error(entry)
      load_entry_page(entry)
      @share_error = CHOOSE_FROM_LIST
      render "feedback_entries/show", status: :unprocessable_content
    end
end
