require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module Thaizplann
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.1

    # Autoload lib
    config.autoload_lib(ignore: %w[assets tasks])

    # 👉 Nome oficial do aplicativo (usar em TODAS as telas)
    config.app_name = "ThaizPlann Finances"

    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")

    config.i18n.default_locale = :'pt-BR'
    config.i18n.available_locales = [ :'pt-BR', :en ]
  end
end
