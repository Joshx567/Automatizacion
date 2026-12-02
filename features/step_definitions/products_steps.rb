Then('I should see the following products:') do |table|
  expected = table.hashes.map do |row|
    { 'name' => row['name'], 'price' => row['price'] }
  end

  actual = inventory_page.product_details.map do |product|
    { 'name' => product['name'], 'price' => product['price'] }
  end

  expect(actual).to match_array(expected)
end

Then('the product catalog should display the following products:') do |table|
  expected = table.hashes.map do |row|
    { 'name' => row['name'], 'price' => row['price'] }
  end

  actual = inventory_page.product_details.map do |product|
    { 'name' => product['name'], 'price' => product['price'] }
  end

  expect(actual).to match_array(expected)
end

Then('the product catalog should display {int} products') do |count|
  expect(inventory_page.product_count).to eq(count)
end

Then('the inventory page should display the title {string}') do |title|
  expect(inventory_page.title).to eq(title)
end

When('the user views the product catalog') do
  expect(inventory_page.on_page?).to be true
end

When('the user opens the product catalog') do
  inventory_page.visit_page
  expect(inventory_page.on_page?).to be true
end

When('I open the details of {string}') do |product_name|
  inventory_page.open_product_details(product_name)
end

When('the user opens the product detail for {string}') do |product_name|
  inventory_page.open_product_details(product_name)
end

Then('I should see the details of {string}:') do |_product_name, table|
  expect(product_page.on_page?).to be true

  expected = table.hashes.first
  actual = product_page.details

  expect(actual['name']).to eq(expected['name'])
  expect(actual['price']).to eq(expected['price'])
  expect(actual['description']).to eq(expected['description'])
end

Then('the product detail should show:') do |table|
  expected = table.hashes.first
  actual = product_page.details

  expect(actual['name']).to eq(expected['name'])
  expect(actual['price']).to eq(expected['price'])
  expect(actual['description']).to eq(expected['description'])
end

Then('the {string} button should be visible') do |label|
  expect(page).to have_button(label)
end

Then('the {string} button should not be visible') do |label|
  expect(page).to have_no_button(label)
end

When('the user sorts the catalog by {string}') do |option|
  inventory_page.sort_by(option)
end

Then('the first product in the catalog should be {string}') do |product_name|
  expect(inventory_page.first_product_name).to eq(product_name)
end

Then('the last product in the catalog should be {string}') do |product_name|
  expect(inventory_page.last_product_name).to eq(product_name)
end

Then('the first product price should be {string}') do |price|
  expect(inventory_page.first_product_price).to eq(price)
end

Then('the last product price should be {string}') do |price|
  expect(inventory_page.last_product_price).to eq(price)
end

When('the user returns to the product catalog') do
  product_page.back_to_products
end
