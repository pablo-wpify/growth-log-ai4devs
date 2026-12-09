require "rails_helper"

# Última administradora activa con operaciones simultáneas (GL-26; T7.3,
# 1.12, PT-9, AM-4). Dos administradoras intentan a la vez quitarse el rol
# o desactivarse entre sí. Los hilos esperan en una barrera para arrancar
# juntos; el bloqueo consultivo serializa los cambios, así que a lo sumo uno
# se aplica y siempre queda al menos una administradora activa.
RSpec.describe "Última administradora con operaciones simultáneas" do
  self.use_transactional_tests = false

  around do |example|
    original = ActiveRecord::Base.connection_db_config
    ActiveRecord::Base.establish_connection(original.configuration_hash.merge(max_connections: 8))
    example.run
  ensure
    ActiveRecord::Base.establish_connection(original)
  end

  let!(:ana) { create_user(email_address: "ana.admin@example.test", name: "Ana Admin", admin: true) }
  let!(:eva) { create_user(email_address: "eva.admin@example.test", name: "Eva Admin", admin: true) }

  after do
    Session.delete_all
    User.delete_all
  end

  def run_concurrently(*operations)
    gate = Queue.new
    results = Queue.new
    threads = operations.map do |operation|
      Thread.new do
        Rails.application.executor.wrap do
          gate.pop
          results << operation.call
        end
      end
    end
    operations.size.times { gate << true }
    threads.each(&:join)
    Array.new(operations.size) { results.pop }
  end

  def active_admins = User.active.where(admin: true).count

  it "al quitarse el rol entre sí, solo una lo logra y queda una administradora activa" do
    results = run_concurrently(
      -> { AccountAdministration.change_role(account: eva, by: ana, admin: false) },
      -> { AccountAdministration.change_role(account: ana, by: eva, admin: false) }
    )
    expect(results.count(&:changed?)).to be <= 1
    expect(active_admins).to eq(1)
  end

  it "al desactivarse entre sí, solo una lo logra y queda una administradora activa" do
    results = run_concurrently(
      -> { AccountAdministration.deactivate(account: eva, by: ana) },
      -> { AccountAdministration.deactivate(account: ana, by: eva) }
    )
    expect(results.count(&:changed?)).to be <= 1
    expect(active_admins).to eq(1)
  end

  it "al cruzar desactivar y quitar el rol, queda una administradora activa" do
    run_concurrently(
      -> { AccountAdministration.deactivate(account: eva, by: ana) },
      -> { AccountAdministration.change_role(account: ana, by: eva, admin: false) }
    )
    expect(active_admins).to eq(1)
  end
end
