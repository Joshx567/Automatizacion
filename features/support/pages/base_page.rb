require 'capybara/dsl'
require 'rspec/expectations'

class BasePage
  include Capybara::DSL
  include RSpec::Matchers

  def open_menu
    find('#react-burger-menu-btn').click
  end

  def logout
    find('[data-test="logout-sidebar-link"]').click
  end
end
