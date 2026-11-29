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

  def back_to_products
    find('[data-test="back-to-products"]').click
  end
end
