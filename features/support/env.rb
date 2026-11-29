require 'rspec/expectations'
require 'capybara'
require 'capybara/dsl'
require 'capybara/rspec/matchers'
require 'capybara/rspec/matcher_proxies'
require 'capybara-screenshot/cucumber'
require 'selenium-webdriver'

# Equivalent to capybara/cucumber, but without its After hook:
# Capybara 3.40 reset_sessions! uses CDP origin '*', which Chrome 158 rejects.
# State is cleared explicitly in hooks.rb instead.
World(Capybara::DSL)
World(Capybara::RSpecMatchers)

Before do
  Capybara.use_default_driver
end

Capybara.app_host = 'https://www.saucedemo.com'
Capybara.save_path = 'screenshots'
Capybara.default_max_wait_time = 15
Capybara.run_server = false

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

Capybara.default_driver = :selenium
Capybara.javascript_driver = :selenium
