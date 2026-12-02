require 'fileutils'
require 'json'

After do |scenario|
  next unless scenario.passed?

  directory = ENV.fetch('STORY_EVIDENCE_DIR')
  FileUtils.mkdir_p(directory)
  name = scenario.name.gsub(/[^A-Za-z0-9_]/, '_')[0, 180]
  path = File.join(directory, "#{name}.png")
  page.save_screenshot(path)
  attach(File.binread(path), 'image/png')
  File.write(File.join(directory, 'browser.json'), JSON.pretty_generate(
    browser: page.driver.browser.capabilities.browser_name,
    version: page.driver.browser.capabilities.browser_version,
    user_agent: page.evaluate_script('navigator.userAgent'),
    headless: ENV['HEADLESS'] == '1',
    app_host: Capybara.app_host, wait_time: Capybara.default_max_wait_time
  ) + "\n")
end
