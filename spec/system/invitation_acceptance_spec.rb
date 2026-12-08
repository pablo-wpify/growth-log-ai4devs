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
end
