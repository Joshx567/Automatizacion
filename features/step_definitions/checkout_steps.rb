When('I start checkout from the cart') do
  cart_page.click_checkout
  expect(checkout_page.on_page?).to be true
end

When('I enter the following customer information for checkout:') do |table|
  data = table.rows_hash
  checkout_page.fill_information(
    first_name: data['first_name'],
    last_name: data['last_name'],
    postal_code: data['postal_code']
  )
end

When('I continue to the order overview') do
  checkout_page.click_continue
  expect(checkout_page.on_overview_page?).to be true
end

Then('I should be on the checkout overview page') do
  expect(checkout_page.on_overview_page?).to be true
end

When('I confirm the purchase') do
  checkout_page.click_finish
  expect(checkout_page.on_complete_page?).to be true
end

Then('I should be on the completed order page') do
  expect(checkout_page.on_complete_page?).to be true
end

Then('I should see the confirmation {string}') do |message|
  expect(checkout_page.confirmation_message).to eq(message)
end
