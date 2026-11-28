require "rails_helper"

# Limpieza del navegador entre pruebas de sistema (M443). Desde Chrome 158,
# `Storage.clearDataForOrigin` rechaza el origen comodín «*» que usa
# Capybara 3.40.0 en ChromeDriver#reset!; spec/support/capybara_chrome_storage_clear.rb
# lo traduce. Esta prueba comprueba que la limpieza ocurre de verdad: las
# cookies y el almacenamiento local de la aplicación desaparecen.
RSpec.describe "Limpieza del navegador entre pruebas", type: :system do
  it "reset_sessions! borra las cookies y el almacenamiento local sin errores" do
    visit new_session_path
    page.execute_script("window.localStorage.setItem('growth-log-prueba', 'x'); document.cookie = 'prueba_reset=1; path=/'")
    expect(page.evaluate_script("window.localStorage.getItem('growth-log-prueba')")).to eq("x")

    expect { Capybara.reset_sessions! }.not_to raise_error

    visit new_session_path
    expect(page.evaluate_script("window.localStorage.getItem('growth-log-prueba')")).to be_nil
    expect(page.evaluate_script("document.cookie")).not_to include("prueba_reset")
  end
end
