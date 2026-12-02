When('the user logs out from the side menu') do
  inventory_page.logout
end

When('the user resets the application state from the side menu') do
  inventory_page.reset_app_state
  # SauceDemo clears cart storage but may leave catalog buttons stale until refresh.
  page.refresh
  expect(inventory_page.on_page?).to be true
end

When('the user opens the About link from the side menu') do
  inventory_page.open_menu
  @main_window = page.current_window
  inventory_page.select_menu_option('About')
end

Then('the user should be redirected to the Sauce Labs website {string}') do |url|
  if page.windows.size > 1
    new_window = page.windows.find { |w| w != @main_window }
    page.switch_to_window(new_window)
  end
  expect(page).to have_current_path(url, url: true)
end
