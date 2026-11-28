require "rails_helper"

# Dos aceptaciones simultáneas del mismo enlace (T1.2 de GL-04; P-66, PT-7,
# tarea 1.3). Determinista: la primera acepta dentro de una transacción que
# queda abierta; la segunda tiene que esperar la fila de la invitación y,
# al confirmarse la primera, no la acepta.
RSpec.describe "Aceptación simultánea de una invitación" do
  self.use_transactional_tests = false

  after do
    Invitation.delete_all
    InvitationDomainPeriod.delete_all
    Session.delete_all
    User.delete_all
  end

  def waiting_on_lock?(pid)
    ActiveRecord::Base.connection_pool.with_connection do |connection|
      connection.select_value(
        "SELECT wait_event_type = 'Lock' FROM pg_stat_activity WHERE pid = #{Integer(pid)}"
      )
    end
  end

  it "solo una de las dos fija la contraseña" do
    admin = create_admin
    InvitationDomains.reconcile!
    user, invitation, token = create_invited_account(invited_by: admin)
    first_password = generated_password
    second_password = generated_password
    accepted = Queue.new
    release = Queue.new
    second_pid = Queue.new

    first = Thread.new do
      ActiveRecord::Base.connection_pool.with_connection do
        ActiveRecord::Base.transaction do
          result = InvitationAcceptance.new(token).accept(password: first_password, password_confirmation: first_password)
          accepted << result.status
          release.pop
        end
      end
    end

    second = nil
    begin
      expect(Timeout.timeout(10) { accepted.pop }).to eq(:accepted)

      second = Thread.new do
        ActiveRecord::Base.connection_pool.with_connection do |connection|
          second_pid << connection.select_value("SELECT pg_backend_pid()")
          InvitationAcceptance.new(token).accept(password: second_password, password_confirmation: second_password).status
        end
      end

      pid = Timeout.timeout(10) { second_pid.pop }
      waited = false
      Timeout.timeout(10) do
        until (waited = waiting_on_lock?(pid)) || !second.alive?
          sleep 0.05
        end
      end
      expect(waited).to be(true), "la segunda aceptación no esperó a la primera"
    ensure
      release << true
      first.join(10)
    end

    expect(second.value).to eq(:invalid_link)
    expect(User.authenticate_by(email_address: user.email_address, password: first_password)).to eq(user)
    expect(User.authenticate_by(email_address: user.email_address, password: second_password)).to be_nil
    expect(invitation.reload.used_at).to be_present
  end
end
