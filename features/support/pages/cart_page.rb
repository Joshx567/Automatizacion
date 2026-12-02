require_relative 'base_page'

class CartPage < BasePage
  def on_page?
    has_current_path?('/cart.html', url: false) && has_css?('.cart_contents_container')
  end

  def item_rows
    all('.cart_item')
  end

  def item_names
    all('.cart_item .inventory_item_name').map(&:text)
  end

  def item_count
    item_rows.size
  end

  def empty?
    item_rows.empty?
  end

  def item(name)
    find(:xpath, "//div[@class='cart_item']" \
                 "[.//div[contains(@class, 'inventory_item_name') and normalize-space(.)=#{xpath_literal(name)}]]")
  end

  def item_quantity(name)
    item(name).find('.cart_quantity').text
  end

  def item_price(name)
    item(name).find('.inventory_item_price').text
  end

  def item_description(name)
    item(name).find('.inventory_item_desc').text
  end

  def remove_product(name)
    item(name).find('button[data-test^="remove"]').click
  end

  def click_checkout
    find('[data-test="checkout"]').click
  end

  def continue_shopping
    find('[data-test="continue-shopping"]').click
  end
end
