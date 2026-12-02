require 'capybara/dsl'
require 'rspec/expectations'

class BasePage
  include Capybara::DSL
  include RSpec::Matchers

  # Builds a valid XPath string literal, including names with apostrophes.
  def xpath_literal(text)
    value = text.to_s
    return "'#{value}'" unless value.include?("'")

    raise ArgumentError, 'XPath literal cannot contain both quote types' if value.include?('"')

    %("#{value}")
  end
end
