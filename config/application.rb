require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module Cafeture
  class Application < Rails::Application
    config.load_defaults 8.0

    config.time_zone = "Asia/Jakarta"
    config.active_record.default_timezone = :local
    config.autoload_lib(ignore: %w[assets tasks])
  end
end

