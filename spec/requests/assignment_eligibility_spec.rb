require "rails_helper"

# Líderes que se pueden asignar y registro de quién asigna (T1.3 de GL-04;
# P-58 B+C y R3, M440 y M441; tarea 1.7). Una administradora no se asigna a
# sí misma, ni asigna una cuenta cuya invitación original emitió o cuyo
# correo corrigió; quien solo reenvió, sí. La regla vale en el servidor, no
# solo en el selector.
RSpec.describe "Administración de personas: elegibilidad de líderes", type: :request do
  let!(:admin) { create_admin }
  let!(:olga) { create_admin(email_address: "olga.admin@example.test", name: "Olga Admin") }
  let!(:ada) { create_person(name: "Ada Ejemplo") }

  def page
    Nokogiri::HTML(response.body)
  end

  def selector_names
    get "/administracion/personas/#{ada.id}"
    page.css("input[type='radio'][name='assignment[leader_id]']").map { |radio| page.at_css("label[for='#{radio["id"]}']").text.strip }
  end

  def assign_leader(leader)
    post "/administracion/personas/#{ada.id}/asignaciones", params: { assignment: { leader_id: leader.id } }
  end

  # Cuenta invitada por `by` que después aceptó: queda activa.
  def accepted_account(by:, email:, name:)
    user, invitation, = create_invited_account(invited_by: by, email_address: email, name: name)
    yield user, invitation if block_given?
    user.update!(password: generated_password)
    user.invitations.pending.update_all(used_at: Time.current)
    user
  end

  def reissue(user, reason:, by:)
    user.invitations.pending.each { |invitation| invitation.revoke!(reason) }
    Invitation.issue!(user: user, invited_by: by)
  end

  def expect_rejected(leader)
    expect { assign_leader(leader) }.not_to change(Assignment, :count)
    expect(response).to have_http_status(:unprocessable_content)
    expect(page.at_css("#leader_id-error").text).to eq("Elegí un líder de la lista.")
  end

  before { sign_in_as(admin) }

  it "el selector muestra «Nombre (correo)» por nombre, con otras administradoras y sin la propia cuenta" do
    create_user(email_address: "luis.lider@example.test", name: "Luis Líder")

    expect(selector_names).to eq([ "Luis Líder (luis.lider@example.test)", "Olga Admin (olga.admin@example.test)" ])
  end

  it "la propia cuenta no figura y el pedido directo responde 422 sin crear nada" do
    expect(selector_names.join).not_to include("Ana Admin")
    expect_rejected(admin)
  end

  it "una cuenta cuya invitación original emitió ella no figura ni se asigna" do
    lara = accepted_account(by: admin, email: "lara.lider@example.test", name: "Lara Líder")

    expect(selector_names.join).not_to include("Lara Líder")
    expect_rejected(lara)
  end

  it "sigue excluida aunque otra administradora haya reenviado o corregido después" do
    resent = accepted_account(by: admin, email: "lara.lider@example.test", name: "Lara Líder") do |user, _|
      reissue(user, reason: "reenviada", by: olga)
    end
    corrected = accepted_account(by: admin, email: "leo.lider@example.test", name: "Leo Líder") do |user, _|
      reissue(user, reason: "correo_corregido", by: olga)
    end

    expect(selector_names.join).not_to include("Lara Líder", "Leo Líder")
    expect_rejected(resent)
    expect_rejected(corrected)
  end

  it "una cuenta que invitó otra y cuyo correo corrigió ella no figura ni se asigna" do
    leo = accepted_account(by: olga, email: "leo.lider@example.test", name: "Leo Líder") do |user, _|
      reissue(user, reason: "correo_corregido", by: admin)
    end

    expect(selector_names.join).not_to include("Leo Líder")
    expect_rejected(leo)
  end

  it "una cuenta que invitó otra y que ella solo reenvió se asigna y registra quién la asignó" do
    lara = accepted_account(by: olga, email: "lara.lider@example.test", name: "Lara Líder") do |user, _|
      reissue(user, reason: "reenviada", by: admin)
    end

    expect(selector_names).to include("Lara Líder (lara.lider@example.test)")
    expect { assign_leader(lara) }.to change(Assignment, :count).by(1)
    expect(Assignment.last.assigned_by).to eq(admin)
  end

  it "otra administradora que no la invitó asigna a la primera, y queda registrado" do
    delete session_path
    sign_in_as(olga)

    expect(selector_names).to include("Ana Admin (ana.admin@example.test)")
    assign_leader(admin)

    expect(response).to redirect_to("/administracion/personas/#{ada.id}")
    expect(Assignment.active.find_by!(leader: admin, person: ada).assigned_by).to eq(olga)
  end

  it "quien asignó se guarda, no cambia al terminar y se muestra en la ficha; sin registro, lo indica" do
    luis = create_user(email_address: "luis.lider@example.test", name: "Luis Líder")
    lara = create_user(email_address: "lara.lider@example.test", name: "Lara Líder")
    internal = assign(lara, ada)

    assign_leader(luis)
    assignment = Assignment.active.find_by!(leader: luis, person: ada)
    expect(assignment.assigned_by).to eq(admin)
    expect(internal.reload.assigned_by).to be_nil

    delete session_path
    sign_in_as(olga)
    patch "/administracion/asignaciones/#{assignment.id}/terminar"
    expect(assignment.reload.assigned_by).to eq(admin)

    get "/administracion/personas/#{ada.id}"
    ended = page.at_css(".assignments-ended")
    expect(ended.text).to include("Luis Líder", "Creada por Ana Admin")
    expect(page.at_css(".assignments-active").text).to include("Lara Líder", "Sin registro de quién la creó")
  end
end
