require 'fileutils'
require 'json'
require_relative '../features/support/configuration'

checks = []
[[{}, false], [{ 'HEADLESS' => '0' }, false], [{ 'HEADLESS' => '1' }, true]].each do |environment, expected|
  raise 'Selección incorrecta de navegador' unless Automation::Configuration.new(environment).headless? == expected
  checks << { environment: environment, headless: expected, status: 'passed' }
end
%w[true false 2 invalid].each do |mode|
  begin
    Automation::Configuration.new('HEADLESS' => mode)
  rescue ArgumentError
    checks << { environment: { 'HEADLESS' => mode }, expected: 'rejected', status: 'passed' }
    next
  end
  raise "HEADLESS inválido fue aceptado: #{mode}"
end
directory = File.expand_path('../evidence/sprint-hu-01-a-hu-15/HU-03', __dir__)
FileUtils.mkdir_p(directory)
File.write(File.join(directory, 'selection.json'), JSON.pretty_generate(story: 'HU-03', checks: checks) + "\n")
puts "HU-03: #{checks.length} comprobaciones de selección de modo aprobadas."
