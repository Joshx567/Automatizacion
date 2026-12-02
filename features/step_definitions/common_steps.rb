Given('I am on the Sauce Demo login page') do
  login_page.visit_page
  expect(login_page.on_page?).to be true
end

Given('the user is on the Sauce Demo login page') do
  login_page.visit_page
  expect(login_page.on_page?).to be true
end

Given('I am on the inventory page') do
  expect(inventory_page.on_page?).to be true
end

Given('the authenticated user is on the inventory page') do
  expect(inventory_page.on_page?).to be true
end

Given('the authenticated user has {string} in the cart') do |product_name|
  expect(inventory_page.on_page?).to be true
  inventory_page.add_product_to_cart(product_name)
  expect(inventory_page.cart_badge).to eq('1')
end

Given('the user is on the checkout information page') do
  inventory_page.click_cart
  expect(cart_page.on_page?).to be true
  cart_page.click_checkout
  expect(checkout_page.on_page?).to be true
end

When('I go to the cart page') do
  inventory_page.click_cart
  expect(cart_page.on_page?).to be true
end

When('the user opens the cart') do
  inventory_page.click_cart
end

Then('I should be on the inventory page') do
  expect(inventory_page.on_page?).to be true
end

Then('the user should be on the inventory page') do
  expect(inventory_page.on_page?).to be true
end

Then('the user should remain on the login page') do
  expect(login_page.on_page?).to be true
  expect(inventory_page.on_page?).to be false
end

Then('the user should be on the Sauce Demo login page') do
  expect(login_page.on_page?).to be true
end

Then('the user should be on the checkout information page') do
  expect(checkout_page.on_page?).to be true
end

Then('the cart page should be displayed') do
  expect(cart_page.on_page?).to be true
end

Then('the checkout overview page should be displayed') do
  expect(checkout_page.on_overview_page?).to be true
end

Then('the checkout complete page should be displayed') do
  expect(checkout_page.on_complete_page?).to be true
end

Then('the product detail page should be displayed') do
  expect(product_page.on_page?).to be true
end

Then('the inventory page should not be displayed') do
  expect(inventory_page.on_page?).to be false
end

Then('the shopping cart icon should be visible') do
  expect(page).to have_css('[data-test="shopping-cart-link"]', visible: true)
end
Given('the user has {string} in the cart and is on the checkout information page') do |product_name|
  expect(inventory_page.on_page?).to be true
  inventory_page.add_product_to_cart(product_name)
  inventory_page.click_cart
  expect(cart_page.on_page?).to be true
  cart_page.click_checkout
  expect(checkout_page.on_page?).to be true
end

Then('the "Checkout" button should be visible on the cart page') do
  expect(page).to have_css('[data-test="checkout"]', visible: true)
end

Then('the "Add to cart" button should be visible on the product detail page') do
  expect(product_page.has_add_button?).to be true
end

Then('the "Remove" button should be visible on the product detail page') do
  expect(product_page.has_remove_button?).to be true
end

Then('the "Add to cart" button should not be visible on the product detail page') do
  expect(product_page.has_add_button?).to be false
end

Then('the "Back to products" button should be visible on the product detail page') do
  expect(page).to have_css('[data-test="back-to-products"]', visible: true)
end
Then('the "Remove" button should not be visible on the product detail page') do
  expect(product_page.has_remove_button?).to be false
end
