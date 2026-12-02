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

  def quantity_for(name)
    item = all('.cart_item', minimum: 1).find do |row|
      row.has_css?('.inventory_item_name', text: name, exact_text: true)
    end
    raise "Product '#{name}' was not found in the cart" unless item

    item.find('.cart_quantity').text
  end
end
