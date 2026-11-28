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

    private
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
