require_relative 'base_page'
require_relative 'login_page'
require_relative 'inventory_page'
require_relative 'product_page'
require_relative 'cart_page'
require_relative 'checkout_page'

module PageObjects
  def login_page
    @login_page ||= LoginPage.new
  end

  def inventory_page
    @inventory_page ||= InventoryPage.new
  end

  def product_page
    @product_page ||= ProductPage.new
  end

  def cart_page
    @cart_page ||= CartPage.new
  end

  def checkout_page
    @checkout_page ||= CheckoutPage.new
  end
end

World(PageObjects)
