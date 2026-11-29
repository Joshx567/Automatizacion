require 'fileutils'

# Capybara.reset_sessions! is intentionally not used: Capybara 3.40 clears
# storage with CDP origin '*', which Chrome 158 rejects. State is reset here
# instead, on the currently loaded login page.
Before do
  page.visit '/'
  page.execute_script('window.localStorage.clear(); window.sessionStorage.clear();')
  page.driver.browser.manage.delete_all_cookies
end

Before('@login_required') do
  login_page.visit_page
  login_page.login('standard_user', 'secret_sauce')
  expect(inventory_page.on_page?).to be true
end

After do |scenario|
  next unless scenario.failed?

  FileUtils.mkdir_p('screenshots')
  name = scenario.name.gsub(/[^A-Za-z0-9_]/, '_')[0..60]
  save_screenshot("screenshots/FAILED_#{name}_#{Time.now.strftime('%Y%m%d_%H%M%S')}.png")
end
