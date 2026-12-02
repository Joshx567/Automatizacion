require_relative 'base_page'

class InventoryPage < BasePage
  def visit_page
    visit '/inventory.html'
  end

  def on_page?
    has_current_path?('/inventory.html', url: false) && has_css?('.inventory_list')
  end

  def title
    find('.title').text
  end

  def product_count
    all('.inventory_item').size
  end

  def product_names
    all('.inventory_item_name').map(&:text)
  end

  def product_prices
    all('.inventory_item_price').map(&:text)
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

  # XPath is used here to locate a product row by its visible name. This keeps
  # the catalog assertions readable while the rest of the framework uses CSS.
  def find_product_item(name)
    find(:xpath, "//div[@class='inventory_item']" \
                 "[.//div[contains(@class, 'inventory_item_name') and normalize-space(.)=#{xpath_literal(name)}]]")
  end

  def add_product_to_cart(name)
    find_product_item(name).find('button[data-test^="add-to-cart"]').click
  end

  def remove_product_from_catalog(name)
    find_product_item(name).find('button[data-test^="remove"]').click
  end

  def remove_button_visible_for?(name)
    find_product_item(name).has_css?('button[data-test^="remove"]', visible: true)
  end

  def add_button_visible_for?(name)
    find_product_item(name).has_css?('button[data-test^="add-to-cart"]', visible: true)
  end

  def open_product_details(name)
    find_product_item(name).find('.inventory_item_name').click
  end

  def sort_by(option)
    dropdown = find('[data-test="product-sort-container"]', visible: true)
    dropdown.find(:xpath, ".//option[normalize-space(.)=#{xpath_literal(option)}]").select_option
  end

  def first_product_name
    product_names.first
  end

  def last_product_name
    product_names.last
  end

  def first_product_price
    product_prices.first
  end

  def last_product_price
    product_prices.last
  end

  def has_cart_badge?
    has_css?('.shopping_cart_badge', visible: true)
  end

  def has_no_cart_badge?
    has_no_css?('.shopping_cart_badge', visible: true)
  end

  def cart_badge
    find('.shopping_cart_badge').text
  end

  def click_cart
    find('[data-test="shopping-cart-link"]').click
  end

  def open_menu
    find('#react-burger-menu-btn').click
  end

  def close_menu
    find('#react-burger-cross-btn').click if has_css?('#react-burger-cross-btn', visible: true)
  end

  def select_menu_option(label)
    find(:xpath, "//a[normalize-space(.)=#{xpath_literal(label)}]").click
  end

  def logout
    open_menu
    select_menu_option('Logout')
  end

  def reset_app_state
    open_menu
    select_menu_option('Reset App State')
    close_menu
  end
end
