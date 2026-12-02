require 'fileutils'
require 'json'
require 'time'
require_relative '../features/support/configuration'

checks = []
[
  [{}, 'https://www.saucedemo.com', 15.0],
  [{ 'APP_HOST' => 'https://www.saucedemo.com', 'WAIT_TIME' => '20' }, 'https://www.saucedemo.com', 20.0],
  [{ 'APP_HOST' => 'http://localhost:3000', 'WAIT_TIME' => '0.5' }, 'http://localhost:3000', 0.5]
].each do |environment, host, wait|
  config = Automation::Configuration.new(environment)
  raise 'Se ignoró una configuración válida' unless config.app_host == host && config.wait_time == wait
  checks << { environment: environment, expected: 'accepted', status: 'passed' }
end
invalid = %w[0 -1 invalid Infinity NaN].map { |value| { 'WAIT_TIME' => value } } +
          %w[/inventory.html ftp://example.test file:///tmp/test].map { |value| { 'APP_HOST' => value } }
invalid.each do |environment|
  begin
    Automation::Configuration.new(environment)
  rescue ArgumentError
    checks << { environment: environment, expected: 'rejected', status: 'passed' }
    next
  end
  raise "Se aceptó una configuración inválida: #{environment}"
end
directory = File.expand_path('../evidence/sprint-hu-01-a-hu-15/HU-02', __dir__)
FileUtils.mkdir_p(directory)
File.write(File.join(directory, 'configuration.json'), JSON.pretty_generate(
  story: 'HU-02', executed_at: Time.now.getlocal('-04:00').iso8601, checks: checks
) + "\n")
puts "HU-02: #{checks.length} comprobaciones de configuración aprobadas."
