When('I add {string} to the cart') do |product_name|
  inventory_page.add_product_to_cart(product_name)
end

When('the user adds {string} to the cart') do |product_name|
  inventory_page.add_product_to_cart(product_name)
end

When('the user adds the displayed product to the cart') do
  product_page.add_to_cart
end

When('the user removes {string} from the catalog') do |product_name|
  inventory_page.remove_product_from_catalog(product_name)
end

When('the user removes {string} from the cart') do |product_name|
  cart_page.remove_product(product_name)
end

When('the user continues shopping') do
  cart_page.continue_shopping
end

Then('the cart badge should show {string}') do |count|
  expect(inventory_page.has_cart_badge?).to be true
  expect(inventory_page.cart_badge).to eq(count)
end

Then('the shopping cart badge should show {string}') do |count|
  expect(inventory_page.has_cart_badge?).to be true
  expect(inventory_page.cart_badge).to eq(count)
end

Then('the shopping cart badge should not be displayed') do
  expect(inventory_page.has_no_cart_badge?).to be true
end

Then('the Remove button should be visible for {string}') do |product_name|
  expect(inventory_page.remove_button_visible_for?(product_name)).to be true
end

Then('the {string} button should be visible for {string}') do |label, product_name|
  visible = case label
            when 'Remove' then inventory_page.remove_button_visible_for?(product_name)
            when 'Add to cart' then inventory_page.add_button_visible_for?(product_name)
            else raise "Unsupported catalog button: #{label}"
            end

  expect(visible).to be true
end

Then('the {string} button should not be visible for {string}') do |label, product_name|
  visible = case label
            when 'Remove' then inventory_page.remove_button_visible_for?(product_name)
            when 'Add to cart' then inventory_page.add_button_visible_for?(product_name)
            else raise "Unsupported catalog button: #{label}"
            end

  expect(visible).to be false
end

Then('the cart should contain {string}') do |product_name|
  expect(cart_page.item_names).to include(product_name)
end

Then(/^the cart should contain (\d+) items?$/) do |count|
  expect(cart_page.item_count).to eq(count.to_i)
end

Then('the cart should be empty') do
  expect(cart_page.empty?).to be true
end

Then('the cart should show the following item:') do |table|
  expected = table.hashes.first
  name = expected['name']

  expect(cart_page.item_names).to include(name)
  expect(cart_page.item_quantity(name)).to eq(expected['quantity'])
  expect(cart_page.item_price(name)).to eq(expected['price'])
end
Then('the {string} button should be visible for {string} in the catalog') do |label, product_name|
  visible = case label
            when 'Remove' then inventory_page.remove_button_visible_for?(product_name)
            when 'Add to cart' then inventory_page.add_button_visible_for?(product_name)
            else raise "Unsupported catalog button: #{label}"
            end
  expect(visible).to be true
end

Then('the {string} button should not be visible for {string} in the catalog') do |label, product_name|
  visible = case label
            when 'Remove' then inventory_page.remove_button_visible_for?(product_name)
            when 'Add to cart' then inventory_page.add_button_visible_for?(product_name)
            else raise "Unsupported catalog button: #{label}"
            end
  expect(visible).to be false
end
When('the user removes the displayed product from the cart') do
  product_page.remove_from_cart
end
