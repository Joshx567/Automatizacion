require_relative 'base_page'

class InventoryPage < BasePage
  def visit_page
    visit '/inventory.html'
  end

  def on_page?
    has_current_path?('/inventory.html', url: false) && has_css?('.inventory_list')
  end

  def catalog_hidden?
    has_no_css?('.inventory_list')
  end

  def has_product_count?(count)
    has_css?('.inventory_item', count: count)
  end

  def sort_products(option_label)
    find('[data-test="product-sort-container"]').find(:option, option_label, exact: true).select_option
  end

  def find_product_item(name)
    all('.inventory_item').find do |item|
      item.has_css?('.inventory_item_name', text: name, exact_text: true)
    end
  end

  def product_details
    all('.inventory_item').map do |item|
      {
        'name' => item.find('.inventory_item_name').text,
        'price' => item.find('.inventory_item_price').text,
        'description' => item.find('.inventory_item_desc').text
      }
    end
  end

  def add_product_to_cart(name)
    item = find_product_item(name)
    raise "Product '#{name}' was not found in the catalog" unless item

    item.find('button[data-test^="add-to-cart"]').click
  end

  def remove_button_visible_for?(name)
    item = find_product_item(name)
    return false unless item

    item.has_css?('button[data-test^="remove"]', visible: true)
  end

  def has_no_add_button_for?(name)
    item = find_product_item(name)
    return false unless item

    item.has_no_css?('button[data-test^="add-to-cart"]')
  end

  def open_product_details(name)
    item = find_product_item(name)
    raise "Product '#{name}' was not found in the catalog" unless item

    item.find('.inventory_item_name').click
  end

  def has_cart_badge?
    has_css?('.shopping_cart_badge', visible: true)
  end

  def has_no_cart_badge?
    has_no_css?('.shopping_cart_badge')
  end

  def cart_badge
    find('.shopping_cart_badge').text
  end

  def click_cart
    find('[data-test="shopping-cart-link"]').click
  end
end
