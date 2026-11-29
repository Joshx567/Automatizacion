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
