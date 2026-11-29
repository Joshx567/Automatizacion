require_relative 'base_page'

class CartPage < BasePage
  def on_page?
    has_current_path?('/cart.html', url: false)
  end

  def item_names
    all('.cart_item .inventory_item_name').map(&:text)
  end

  def click_checkout
    find('[data-test="checkout"]').click
  end
end
