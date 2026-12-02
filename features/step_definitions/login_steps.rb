When('I enter {string} as username') do |username|
  login_page.enter_username(username)
end

When('I enter {string} as password') do |password|
  login_page.enter_password(password)
end

When('I click the Login button') do
  login_page.click_login
end

Then('I should see the error {string}') do |message|
  expect(login_page.has_error_message?(message)).to be true
end

Then('the login form should no longer be visible') do
  expect(login_page.has_no_login_form?).to be true
end

When('I open the application menu') do
  inventory_page.open_menu
end

When('I select Logout') do
  inventory_page.logout
end

Then('the username and password fields should be visible') do
  expect(login_page.credentials_fields_visible?).to be true
end
