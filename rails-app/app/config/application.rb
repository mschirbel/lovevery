require "rails"
# Load only what we need (no ActiveRecord, Mailer, etc.)
require "action_controller/railtie"

module HelloApi
  class Application < Rails::Application
    config.load_defaults 7.1
    config.api_only = true
  end
end
