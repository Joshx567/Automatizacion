require 'bigdecimal'

When('I open the product catalog') do
  inventory_page.visit_page
end

Then('the catalog should contain exactly {int} different products') do |count|
  expect(inventory_page.has_product_count?(count)).to be true
  products = inventory_page.product_details
  expect(products.map { |product| product.fetch('name') }.uniq.length).to eq(count)
  products.each do |product|
    expect(product.fetch('name')).not_to be_empty
    expect(product.fetch('price')).to match(/\A\$\d+\.\d{2}\z/)
  end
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

  expect(expected.fetch('name')).to eq(product_name)
  expect(actual.fetch('name')).to eq(product_name)
  expect(actual.fetch('price')).to eq(expected.fetch('price'))
  expect(actual.fetch('description')).not_to be_empty
  expect(actual.fetch('description')).to eq(expected.fetch('description'))
end

Given('the catalog uses the sort option {string}') do |option|
  inventory_page.sort_products(option)
end

When('I sort the catalog using {string}') do |option|
  expect(inventory_page.has_product_count?(6)).to be true
  @catalog_before_sort = inventory_page.product_details
  inventory_page.sort_products(option)
end

Then('the product names should be in {string} alphabetical order') do |direction|
  expect(%w[ascending descending]).to include(direction)
  expected = @catalog_before_sort.map { |product| product.fetch('name') }.sort
  expected.reverse! if direction == 'descending'
  actual = inventory_page.product_details.map { |product| product.fetch('name') }
  expect(actual).to eq(expected)
end

Then('the catalog should still contain the same six products') do
  expect(inventory_page.has_product_count?(6)).to be true
  expect(inventory_page.product_details).to match_array(@catalog_before_sort)
end

Then('the product prices should be in {string} numeric order') do |direction|
  expect(%w[ascending descending]).to include(direction)
  expected = @catalog_before_sort.map { |product| BigDecimal(product.fetch('price').delete_prefix('$')) }.sort
  expected.reverse! if direction == 'descending'
  actual = inventory_page.product_details.map { |product| BigDecimal(product.fetch('price').delete_prefix('$')) }
  expect(actual).to eq(expected)
end
