# Cuentas en la vista de administración (T1.2 de GL-04; P-64, P-67, P-68 y
# P-72): listado, invitar con confirmación previa y corregir el correo de
# una cuenta invitada. El primer envío de un formulario solo valida y
# muestra la confirmación; recién el envío confirmado crea y envía.
module Administration
  class AccountsController < BaseController
    def index
      load_accounts_index
    end

    def new
      administered_accounts
      @form = AccountInvitationForm.new(role: "leader")
      @blocker = AccountInvitations.blocker
    end

    def create
      administered_accounts
      @form = AccountInvitationForm.new(invitation_params)

      if params[:revise].present?
        render :new
      elsif params[:confirmed] != "1"
        show_confirmation(:confirm)
      else
        invite
      end
    end

    def edit
      @account = invited_account
      @form = AccountEmailCorrectionForm.new(user: @account, email_address: @account.email_address)
      @blocker = AccountInvitations.blocker
    end

    def update
      @account = invited_account
      @form = AccountEmailCorrectionForm.new(user: @account, email_address: params.dig(:account, :email_address))

      if params[:revise].present?
        render :edit
      elsif params[:confirmed] != "1"
        show_confirmation(:confirm_correction, form_view: :edit)
      else
        correct_email
      end
    end

    # GL-26 (T7.2; 1.11, AM-2, P-99 a P-101): desactivar una cuenta activa
    # ajena. Un pedido repetido vuelve al listado sin aviso.
    def deactivate
      account = administered_accounts.find(params[:id])
      apply AccountAdministration.deactivate(account: account, by: Current.user),
            notice: "Cuenta de #{account.name} desactivada. Ya no puede iniciar sesión y sus sesiones abiertas dejaron de valer."
    end

    # GL-26 (T7.3; 1.12, AM-4, P-98, P-100): «administradora» o «lider».
    ROLES = { "administradora" => true, "lider" => false }.freeze
    def change_role
      account = administered_accounts.find(params[:id])
      return render_accounts_index_with([ AccountAdministration::NOT_ACTIVE ]) unless ROLES.key?(params[:rol])

      admin = ROLES.fetch(params[:rol])
      apply AccountAdministration.change_role(account: account, by: Current.user, admin: admin),
            notice: "#{account.name} ahora es #{admin ? "administradora" : "líder"}."
    end

    private
      def apply(result, notice:)
        return render_accounts_index_with([ result.error ]) if result.rejected?

        redirect_to administration_accounts_path, notice: (notice if result.changed?)
      end

      # El rol no se asigna en masa: AccountInvitationForm lo valida contra
      # «Líder» y «Administradora» y la cuenta solo recibe `admin` desde ahí.
      def invitation_params
        params.fetch(:account, {}).permit(:name, :email_address).merge(role: params.dig(:account, :role).to_s)
      end

      def show_confirmation(view, form_view: :new)
        @blocker = AccountInvitations.blocker
        if @blocker.nil? && @form.valid?
          render view
        else
          render form_view, status: :unprocessable_content
        end
      end

      def invite
        result = AccountInvitations.invite(@form, by: Current.user)
        case result.status
        when :sent
          redirect_to administration_accounts_path, notice: "Invitación enviada a #{result.user.email_address}."
        when :delivery_failed
          render_accounts_index_with(result.errors)
        else
          @errors = result.errors
          @blocker = AccountInvitations.blocker
          render :new, status: :unprocessable_content
        end
      end

      def correct_email
        result = AccountInvitations.correct_email(@form, by: Current.user)
        case result.status
        when :sent
          redirect_to administration_accounts_path, notice: "Correo corregido. Invitación enviada a #{result.user.email_address}."
        when :delivery_failed
          render_accounts_index_with(result.errors)
        else
          @errors = result.errors
          @account.reload
          render :edit, status: :unprocessable_content
        end
      end
  end
end
