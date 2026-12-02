require_relative 'base_page'

class LoginPage < BasePage
  def visit_page
    visit '/'
  end

  def on_page?
    has_css?('#login-button', visible: true)
  end

  def enter_username(username)
    set_input_value('user-name', username)
  end

  def has_no_login_form?
    has_no_css?('[data-test="login-button"]')
  end

  def credentials_fields_visible?
    has_css?('[data-test="username"]', visible: true) &&
      has_css?('[data-test="password"]', visible: true)
  end

  def enter_password(password)
    set_input_value('password', password)
  end

  def click_login
    find('[data-test="login-button"]').click
  end

  def login(username, password)
    enter_username(username)
    enter_password(password)
    click_login
  end

  def has_error_message?(expected_text)
    has_css?('[data-test="error"]', text: expected_text, exact_text: true)
  end

  private

  # SauceDemo uses controlled React inputs. After a previous login in the same
  # Chrome session, keyboard events no longer update their state; using the
  # native setter + input event keeps the interaction reliable. React commits
  # the new state asynchronously, so wait for it before submitting the form.
  def set_input_value(id, value)
    raise "Input ##{id} not found" unless has_css?("##{id}", visible: :all, wait: 10)

    execute_script(<<~JS, id, value)
      var el = document.querySelector('#' + arguments[0]);
      var setter = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, 'value').set;
      setter.call(el, arguments[1]);
      el.dispatchEvent(new Event('input', { bubbles: true }));
    JS

    wait_for_react_value(id, value)
  end

  def wait_for_react_value(id, value)
    deadline = Time.now + Capybara.default_max_wait_time

    loop do
      actual = execute_script(<<~JS, id)
        var el = document.querySelector('#' + arguments[0]);
        var key = Object.keys(el).find(function(k) { return k.indexOf('__reactProps$') === 0; });
        return key ? el[key].value : null;
      JS
      return if actual == value
      break if Time.now >= deadline

      sleep 0.05
    end

    raise "React state for ##{id} was not updated to #{value.inspect}"
  end
end
