When('I open the product catalog') do
  inventory_page.visit_page
end

Then('I should see the following products:') do |table|
  expected = table.hashes.map do |row|
    { 'name' => row['name'], 'price' => row['price'] }
  end

  actual = inventory_page.product_details.map do |product|
    { 'name' => product['name'], 'price' => product['price'] }
  end

  expect(actual).to match_array(expected)
end

When('I open the details of {string}') do |product_name|
  inventory_page.open_product_details(product_name)
end

Then('I should see the details of {string}:') do |product_name, table|
  expect(product_page.on_page?).to be true

  expected = table.hashes.first
  actual = product_page.details

  expect(actual['name']).to eq(expected['name'])
  expect(actual['price']).to eq(expected['price'])
  expect(actual['description']).to eq(expected['description'])
end
