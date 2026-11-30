require 'rspec/expectations'
require 'capybara'
require 'capybara/dsl'
require 'capybara/rspec/matchers'
require 'capybara/rspec/matcher_proxies'
require 'capybara-screenshot'
require 'selenium-webdriver'

# Equivalent to capybara/cucumber, but without its After hook:
# Capybara 3.40 reset_sessions! uses CDP origin '*', which Chrome 158 rejects.
# State is cleared explicitly in hooks.rb instead.
World(Capybara::DSL)
World(Capybara::RSpecMatchers)

wait_time = Float(ENV.fetch('WAIT_TIME', '15'))
raise ArgumentError, 'WAIT_TIME must be a positive, finite number' unless wait_time.positive? && wait_time.finite?

Capybara.configure do |config|
  config.app_host = ENV.fetch('APP_HOST', 'https://www.saucedemo.com')
  config.save_path = File.expand_path('../../screenshots', __dir__)
  config.default_max_wait_time = wait_time
  config.run_server = false
  config.default_driver = :selenium
  config.javascript_driver = :selenium
end

# The Cucumber integration in hooks.rb owns failure capture and report attachments.
Capybara::Screenshot.register_filename_prefix_formatter(:cucumber) do |scenario|
  name = scenario.name.gsub(/[^A-Za-z0-9_]/, '_')[0, 61]
  "FAILED_#{name}"
end
Capybara::Screenshot.append_random = true

Capybara.register_driver :selenium do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.add_argument('--window-size=1920,1080')
  options.add_argument('--disable-dev-shm-usage')
  options.add_argument('--no-first-run')
  options.add_argument('--no-default-browser-check')
  options.add_argument('--password-store=basic')
  options.add_argument('--disable-save-password-bubble')
  options.add_argument('--disable-features=PasswordManagerOnboarding')
  options.add_argument('--headless=new') if ENV['HEADLESS'] == '1'

  # Chrome shows a native "change/save password" prompt in headed mode and can
  # pause the page until it is dismissed. Disable it for deterministic runs.
  options.add_preference('credentials_enable_service', false)
  options.add_preference('profile.password_manager_enabled', false)
  options.add_preference('profile.password_manager_leak_detection', false)

  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
end
