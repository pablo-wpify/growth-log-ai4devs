# Reenviar la invitación de una cuenta invitada (T1.2 de GL-04; P-66 y
# P-72). El enlace anterior deja de servir y se emite uno nuevo de 72 horas,
# atribuido a quien reenvía (M440).
module Administration
  class InvitationsController < BaseController
    def create
      account = invited_account
      result = AccountInvitations.resend(account, by: Current.user)

      if result.success?
        redirect_to administration_accounts_path, notice: "Invitación reenviada a #{account.email_address}."
      else
        render_accounts_index_with(result.errors)
      end
    end
  end
end
