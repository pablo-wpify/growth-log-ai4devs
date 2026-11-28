require "rails_helper"

# Dos reconciliaciones simultáneas no duplican períodos (T1.2 de GL-04;
# M434, tarea 1.6). Determinista: la primera reconcilia dentro de una
# transacción que queda abierta; la segunda tiene que esperar el bloqueo
# consultivo, y recién al confirmar la primera ve los períodos abiertos.
RSpec.describe "Reconciliación de dominios simultánea" do
  self.use_transactional_tests = false

  after do
    InvitationDomainPeriod.delete_all
  end

  def waiting_on_lock?(pid)
    ActiveRecord::Base.connection_pool.with_connection do |connection|
      connection.select_value(
        "SELECT wait_event_type = 'Lock' FROM pg_stat_activity WHERE pid = #{Integer(pid)}"
      )
    end
  end

  it "la segunda espera a la primera y queda un solo período abierto por dominio" do
    configure_invitation_domains("example.test, otro.test")
    reconciled = Queue.new
    release = Queue.new
    second_pid = Queue.new

    first = Thread.new do
      ActiveRecord::Base.connection_pool.with_connection do
        ActiveRecord::Base.transaction do
          InvitationDomains.reconcile!
          reconciled << true
          release.pop
        end
      end
    end

    second = nil
    begin
      expect(Timeout.timeout(10) { reconciled.pop }).to be(true)

      second = Thread.new do
        ActiveRecord::Base.connection_pool.with_connection do |connection|
          second_pid << connection.select_value("SELECT pg_backend_pid()")
          InvitationDomains.reconcile!
          :done
        end
      end

      pid = Timeout.timeout(10) { second_pid.pop }
      waited = false
      Timeout.timeout(10) do
        until (waited = waiting_on_lock?(pid)) || !second.alive?
          sleep 0.05
        end
      end
      expect(waited).to be(true), "la segunda reconciliación no esperó el bloqueo"
    ensure
      release << true
      first.join(10)
    end

    expect(second.value).to eq(:done)
    expect(InvitationDomainPeriod.open.group(:domain).count).to eq("example.test" => 1, "otro.test" => 1)
  end
end
