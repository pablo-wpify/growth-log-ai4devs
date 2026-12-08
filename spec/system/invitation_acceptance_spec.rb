require "rails_helper"

# Aceptar una invitación en el navegador (GL-22). El enlace del correo es
# genérico: la persona escribe el código, la página lo envía por POST y
# después elige su contraseña. Con Turbo Drive una respuesta 200 a un
# formulario no se muestra, así que el formulario de contraseña tiene que
# verse igual en el navegador. Solo datos ficticios; no se envía correo.
RSpec.describe "Aceptación de invitaciones en el navegador", type: :system do
  let!(:admin) { create_admin }

  before { InvitationDomains.reconcile! }

  it "con el código escrito a mano, activa la cuenta sin que el código llegue a la URL" do
    user, invitation, code = create_invited_account(invited_by: admin)
    password = generated_password(length: 20)

    visit invitation_acceptance_path
    fill_in "Código de invitación", with: Invitation.format_code(code).upcase
    click_button "Continuar"

    expect(page).to have_text("Lara Líder")
    expect(page).to have_field("Contraseña")
    expect(page.current_url).not_to include(code)
    expect(invitation.reload.used_at).to be_nil

    fill_in "Contraseña", with: password
    fill_in "Repetí la contraseña", with: password
    click_button "Activar mi cuenta"

    expect(page).to have_text("Tu cuenta está activa. Iniciá sesión.")
    expect(page.current_url).not_to include(code)
    expect(user.reload).to be_active
  end

  # Regresión de GL-22: en producción el POST del código respondió 422
  # (InvalidAuthenticityToken) porque la página enviaba
  # `Referrer-Policy: no-referrer` y, con esa política, Chrome manda
  # `Origin: null` en el envío del propio formulario. El entorno de pruebas
  # desactiva CSRF; acá se activa como en producción, con la verificación del
  # origen, para que el navegador real recorra los dos POST.
  context "con la protección CSRF de producción" do
    around do |example|
      original = ActionController::Base.allow_forgery_protection
      ActionController::Base.allow_forgery_protection = true
      example.run
    ensure
      ActionController::Base.allow_forgery_protection = original
    end

    it "verifica el código y activa la cuenta sin que el navegador envíe un origen nulo" do
      expect(ActionController::Base.forgery_protection_origin_check).to be(true)
      user, invitation, code = create_invited_account(invited_by: admin)
      password = generated_password(length: 20)

      visit invitation_acceptance_path
      fill_in "Código de invitación", with: code
      click_button "Continuar"

      expect(page).to have_field("Contraseña")
      expect(invitation.reload.used_at).to be_nil

      fill_in "Contraseña", with: password
      fill_in "Repetí la contraseña", with: password
      click_button "Activar mi cuenta"

      expect(page).to have_text("Tu cuenta está activa. Iniciá sesión.")
      expect(user.reload).to be_active
      expect(invitation.reload.used_at).to be_present
    end
  end
end
