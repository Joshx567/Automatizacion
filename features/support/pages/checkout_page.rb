require_relative 'base_page'

class CheckoutPage < BasePage
  def on_page?
    has_current_path?('/checkout-step-one.html', url: false) && has_css?('#first-name')
  end

  def fill_information(first_name:, last_name:, postal_code:)
    fill_in 'first-name', with: first_name.to_s
    fill_in 'last-name', with: last_name.to_s
    fill_in 'postal-code', with: postal_code.to_s
  end

  def click_continue
    find('[data-test="continue"]').click
  end

  def has_error?(message)
    has_css?('[data-test="error"]', text: message)
  end

  def on_overview_page?
    has_current_path?('/checkout-step-two.html', url: false) && has_css?('[data-test="finish"]')
  end

  def overview_item_count
    all('.cart_item').size
  end

  def subtotal
    find('.summary_subtotal_label').text
  end

  def tax
    find('.summary_tax_label').text
  end

  def total
    find('.summary_total_label').text
  end

  def payment_information
    find('[data-test="payment-info-value"]').text
  end

  def shipping_information
    find('[data-test="shipping-info-value"]').text
  end

  def click_cancel
    find('[data-test="cancel"]').click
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

  def back_home
    find('[data-test="back-to-products"]').click
  end
end
