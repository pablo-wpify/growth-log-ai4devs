# Compatibilidad de Capybara 3.40.0 con Chrome 158 (M443).
#
# Causa: `Capybara::Selenium::Driver::ChromeDriver#reset!` termina con
#   execute_cdp('Storage.clearDataForOrigin', origin: '*', storageTypes: ...)
# para borrar cookies y almacenamiento local de todos los orígenes. Desde
# Chrome 158 (instalado el 22/11/2026), ese comando rechaza el comodín:
# «invalid argument: * is not a valid URL», y toda prueba de sistema falla
# al limpiar el navegador. Capybara 3.40.0 es la última versión publicada.
#
# Ajuste: solo esa llamada se traduce a dos operaciones que Chrome acepta:
# - cookies: `Network.clearBrowserCookies`, el mismo comando que Capybara
#   usa para borrarlas (ChromeDriver#delete_all_cookies);
# - el resto (almacenamiento local): `Storage.clearDataForOrigin` para cada
#   origen que visitó la sesión desde la última limpieza.
# Cualquier otro comando sigue igual. spec/system/browser_reset_spec.rb
# comprueba que la limpieza borra de verdad.
#
# Se aplica solo con Capybara 3.40.0: con otra versión no se carga, y si el
# problema sigue, las pruebas de sistema fallan a la vista para revisarlo.
require "capybara/selenium/driver"
require "capybara/selenium/driver_specializations/chrome_driver"

module CapybaraChromeStorageClear
  PATCHED_CAPYBARA_VERSION = "3.40.0".freeze

  def visit(path)
    super
    origin = URI.parse(path.to_s).then { |uri| "#{uri.scheme}://#{uri.host}#{":#{uri.port}" if uri.port}" if uri.host }
    (@visited_origins ||= Set.new) << origin if origin
  rescue URI::InvalidURIError
    nil
  end

  private
    def execute_cdp(cmd, params = {})
      return super unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

      types = params[:storageTypes].to_s.split(",")
      super("Network.clearBrowserCookies") if types.include?("cookies")
      other_types = types - [ "cookies" ]
      if other_types.any?
        Array(@visited_origins).each do |origin|
          super("Storage.clearDataForOrigin", origin: origin, storageTypes: other_types.join(","))
        end
      end
      @visited_origins&.clear
      nil
    end
end

if Capybara::VERSION == CapybaraChromeStorageClear::PATCHED_CAPYBARA_VERSION
  Capybara::Selenium::Driver::ChromeDriver.prepend(CapybaraChromeStorageClear)
end
