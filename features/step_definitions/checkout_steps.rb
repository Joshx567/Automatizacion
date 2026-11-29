When('I proceed to checkout') do
  cart_page.click_checkout
  expect(checkout_page.on_page?).to be true
end

When('I complete the checkout information with:') do |table|
  data = table.rows_hash
  checkout_page.fill_information(
    first_name: data['first_name'],
    last_name: data['last_name'],
    postal_code: data['postal_code']
  )
end

When('I click Continue') do
  checkout_page.click_continue
  expect(checkout_page.on_overview_page?).to be true
end

Then('I should be on the checkout overview page') do
  expect(checkout_page.on_overview_page?).to be true
end

When('I click Finish') do
  checkout_page.click_finish
  expect(checkout_page.on_complete_page?).to be true
end

Then('I should see the confirmation {string}') do |message|
  expect(checkout_page.confirmation_message).to eq(message)
end
