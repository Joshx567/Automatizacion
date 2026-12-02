Given('I am on the Sauce Demo login page') do
  login_page.visit_page
  expect(login_page.on_page?).to be true
end

Given('I am on the inventory page') do
  expect(inventory_page.on_page?).to be true
end

Given('I am logged in to SauceDemo') do
  expect(inventory_page.on_page?).to be true
end

Then('I should remain on the login page') do
  expect(page).to have_current_path('/', url: false)
  expect(login_page.on_page?).to be true
end

When('I go to the cart page') do
  inventory_page.click_cart
  expect(cart_page.on_page?).to be true
end

Then('I should be on the inventory page') do
  expect(inventory_page.on_page?).to be true
end

Then('the product catalog should not be visible') do
  expect(inventory_page.catalog_hidden?).to be true
end

When('I visit the protected inventory URL directly') do
  inventory_page.visit_page
end
