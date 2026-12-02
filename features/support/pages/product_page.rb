require_relative 'base_page'

class ProductPage < BasePage
  def on_page?
    has_current_path?('/inventory-item.html', url: false, ignore_query: true) && has_css?('.inventory_details_container')
  end

  def details
    {
      'name' => find('.inventory_details_name').text,
      'price' => find('.inventory_details_price').text,
      'description' => find('.inventory_details_desc').text
    }
  end

  def add_to_cart
    find('[data-test="add-to-cart"]').click
  end

  def remove_from_cart
    find('[data-test="remove"]').click
  end

  def has_add_button?
    has_css?('[data-test="add-to-cart"]', visible: true)
  end

  def has_remove_button?
    has_css?('[data-test="remove"]', visible: true)
  end

  def back_to_products
    find('[data-test="back-to-products"]').click
  end
end
