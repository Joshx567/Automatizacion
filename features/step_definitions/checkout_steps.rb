When('the user proceeds to checkout') do
  cart_page.click_checkout
end

When('I proceed to checkout') do
  cart_page.click_checkout
end

When('the user completes the checkout information with:') do |table|
  data = table.hashes.first || table.rows_hash
  checkout_page.fill_information(
    first_name: data['first_name'],
    last_name: data['last_name'],
    postal_code: data['postal_code']
  )
end

When('I complete the checkout information with:') do |table|
  data = table.rows_hash
  checkout_page.fill_information(
    first_name: data['first_name'],
    last_name: data['last_name'],
    postal_code: data['postal_code']
  )
end

When('the user submits the checkout information:') do |table|
  data = table.hashes.first
  checkout_page.fill_information(
    first_name: data['first_name'],
    last_name: data['last_name'],
    postal_code: data['postal_code']
  )
  checkout_page.click_continue
end

When('the user continues to the checkout overview') do
  checkout_page.click_continue unless checkout_page.on_overview_page?
end

When('I click Continue') do
  checkout_page.click_continue
end

When('the user finishes the purchase') do
  checkout_page.click_finish
end

When('I click Finish') do
  checkout_page.click_finish
end

When('the user cancels the checkout information') do
  checkout_page.click_cancel
end

When('the user returns home from the checkout complete page') do
  checkout_page.back_home
end

Then('the confirmation message {string} should be visible') do |message|
  expect(checkout_page.confirmation_message).to eq(message)
end

Then('I should see the confirmation {string}') do |message|
  expect(checkout_page.confirmation_message).to eq(message)
end

Then('the checkout error {string} should be displayed') do |message|
  expect(checkout_page.has_error?(message)).to be true
end

Then(/^the overview should show (\d+) items?$/) do |count|
  expect(checkout_page.overview_item_count).to eq(count.to_i)
end

Then('the overview payment information should be {string}') do |value|
  expect(checkout_page.payment_information).to eq(value)
end

Then('the overview shipping information should be {string}') do |value|
  expect(checkout_page.shipping_information).to eq(value)
end

Then('the overview subtotal should be {string}') do |value|
  expect(checkout_page.subtotal).to eq(value)
end

Then('the overview tax should be {string}') do |value|
  expect(checkout_page.tax).to eq(value)
end

Then('the overview total should be {string}') do |value|
  expect(checkout_page.total).to eq(value)
end
When('the user cancels the checkout overview') do
  checkout_page.click_cancel
end
