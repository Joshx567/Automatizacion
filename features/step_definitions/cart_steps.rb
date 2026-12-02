Given('my cart is empty') do
  expect(inventory_page.has_no_cart_badge?).to be true
end

When('I add {string} to the cart') do |product_name|
  inventory_page.add_product_to_cart(product_name)
end

Then('the cart badge should show {string}') do |count|
  expect(inventory_page.has_cart_badge?).to be true
  expect(inventory_page.cart_badge).to eq(count)
end

Then('the Remove button should be visible for {string}') do |product_name|
  expect(inventory_page.remove_button_visible_for?(product_name)).to be true
end

Then('the cart should contain {string}') do |product_name|
  expect(cart_page.item_names).to include(product_name)
end

Then('the Add to cart button should not be visible for {string}') do |product_name|
  expect(inventory_page.has_no_add_button_for?(product_name)).to be true
end

Then('the cart should show quantity {string} for {string}') do |quantity, product_name|
  expect(cart_page.quantity_for(product_name)).to eq(quantity)
end
