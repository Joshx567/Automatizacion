require_relative 'base_page'

class CheckoutPage < BasePage
  def on_page?
    has_current_path?('/checkout-step-one.html', url: false) && has_css?('#first-name')
  end

  def fill_information(first_name:, last_name:, postal_code:)
    fill_in 'first-name', with: first_name
    fill_in 'last-name', with: last_name
    fill_in 'postal-code', with: postal_code
  end

  def click_continue
    find('[data-test="continue"]').click
  end

  def on_overview_page?
    has_current_path?('/checkout-step-two.html', url: false) && has_css?('[data-test="finish"]')
  end

  def click_finish
    find('[data-test="finish"]').click
  end

  def on_complete_page?
    has_current_path?('/checkout-complete.html', url: false) && has_css?('[data-test="complete-header"]')
  end

  def confirmation_message
    find('[data-test="complete-header"]').text
  end
end
