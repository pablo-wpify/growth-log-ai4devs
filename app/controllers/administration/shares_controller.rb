# Comparticiones en la administración (GL-28; I8, T8.1; 1.13, AM-3, PP-8,
# RN-9 y RN-11; P-102 a P-108). Una administradora activa consulta las
# vigentes con metadatos mínimos y revoca una con motivo obligatorio. Nada
# de esto consulta `feedback_entries`: el autor es quien compartió y la
# persona sale de la asignación del destinatario. La revocación del autor
# (GL-19) no cambia.
module Administration
  class SharesController < BaseController
    PER_PAGE = 20
    REASON_REQUIRED = "Indicá el motivo de la revocación.".freeze

    def index
      load_shares_page
    end

    # Con el motivo vacío, la lista vuelve con 422 y el error en su fila.
    # Si la compartición ya no estaba vigente, vuelve a la lista sin aviso
    # y sin tocar la revocación anterior, como el autor en GL-19.
    def revoke
      share = administered_shares.includes(:shared_by, :recipient).find(params[:id])

      case share.revoke_by_administration(by: Current.user, reason: params.dig(:share, :revocation_reason))
      when :reason_required
        @reason_errors = { share.id => REASON_REQUIRED }
        load_shares_page
        render :index, status: :unprocessable_content
      when :revoked
        redirect_to administration_shares_path(pagina: page_param), notice: "Revocaste la compartición de #{share.shared_by.name} con #{share.recipient.name}."
      else
        redirect_to administration_shares_path(pagina: page_param)
      end
    end

    private
      def load_shares_page
        shares = administered_shares.open_for_administration
        @total = shares.count
        @pages = [ (@total.to_f / PER_PAGE).ceil, 1 ].max
        @page = params[:pagina].to_i.clamp(1, @pages)
        @shares = shares.includes(:shared_by, :recipient, assignment: :person)
                        .order(created_at: :desc, id: :desc)
                        .offset((@page - 1) * PER_PAGE).limit(PER_PAGE).to_a
        @reason_errors ||= {}
      end

      def page_param
        page = params[:pagina].to_i
        page > 1 ? page : nil
      end
  end
end
