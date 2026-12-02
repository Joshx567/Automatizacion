module IsolationState
  class << self
    attr_accessor :window_handle
  end
end

Given('the next isolated scenario has started on the login page') do
  expect(login_page.on_page?).to be true
end

When('I store isolation verification values in cookies and browser storage') do
  page.execute_script("localStorage.setItem('story_isolation', 'seed'); sessionStorage.setItem('story_isolation', 'seed'); document.cookie = 'story_isolation=seed; path=/';")
end

Then('the isolation verification values should exist in the current browser') do
  expect(page.evaluate_script("localStorage.getItem('story_isolation')")).to eq('seed')
  expect(page.evaluate_script("sessionStorage.getItem('story_isolation')")).to eq('seed')
  expect(page.driver.browser.manage.cookie_named('story_isolation')[:value]).to eq('seed')
  IsolationState.window_handle = page.driver.browser.window_handle
end

When('I inspect the state left by the previous isolation scenario') do
  @isolated_state = {
    local_storage: page.evaluate_script('localStorage.length'),
    session_storage: page.evaluate_script('sessionStorage.length'),
    cookies: page.driver.browser.manage.all_cookies,
    window_handle: page.driver.browser.window_handle
  }
end

Then('no previous cookies or browser storage values should remain') do
  expect(@isolated_state.fetch(:local_storage)).to eq(0)
  expect(@isolated_state.fetch(:session_storage)).to eq(0)
  expect(@isolated_state.fetch(:cookies)).to be_empty
end

Then('I should still be using the original browser window') do
  expect(IsolationState.window_handle).not_to be_nil
  expect(@isolated_state.fetch(:window_handle)).to eq(IsolationState.window_handle)
end
