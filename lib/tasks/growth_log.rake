namespace :growth_log do
  desc "Crea el primer administrador (EMAIL y NOMBRE opcionales; la contraseña se pide sin eco)"
  task crear_administrador: :environment do
    status = InitialAdministratorCommand.new.call
    exit(status) unless status.zero?
  end
end

namespace :growth_log do
  desc "Prepara el conjunto de datos ficticios de desarrollo (solo en development; no modifica ni borra registros existentes)"
  task datos_ficticios: :environment do
    status = DevelopmentSampleDataCommand.new.call
    exit(status) unless status.zero?
  end

  desc "Establece la contraseña de una cuenta del conjunto ficticio (solo en development; EMAIL opcional; la contraseña se pide sin eco)"
  task contrasena_ficticia: :environment do
    status = SampleAccountPasswordCommand.new.call
    exit(status) unless status.zero?
  end
end

namespace :growth_log do
  desc "Prepara el conjunto demo (solo en producción con GROWTH_LOG_DEMO_INSTANCE; no modifica ni borra registros existentes)"
  task datos_demo: :environment do
    status = DemoDataCommand.new.call
    exit(status) unless status.zero?
  end
end

namespace :growth_log do
  namespace :correo do
    desc "Informa qué variables del correo de producción faltan (GL-22), sin mostrar sus valores"
    task estado: :environment do
      require Rails.root.join("lib/production_mail_settings").to_s
      exit ProductionMailSettings.report
    end

    desc "Comprueba el token OAuth de Gmail sin enviar correo ni mostrar valores (GL-22)"
    task oauth: :environment do
      require Rails.root.join("lib/production_mail_settings").to_s
      require Rails.root.join("lib/gmail_api_delivery").to_s
      exit ProductionMailSettings.oauth_report(delivery: GmailApiDelivery.new(ProductionMailSettings.gmail))
    end
  end
end
