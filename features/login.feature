Feature: SauceDemo login

  In order to access the store
  As a registered customer
  I want to log in with valid and invalid credentials

  @smoke @hu_01 @hu_02 @hu_03 @hu_05
  Scenario: TC-01 Registered customer signs in with valid credentials and reaches the inventory
    Given I am on the Sauce Demo login page
    When I enter "standard_user" as username
    And I enter "secret_sauce" as password
    And I click the Login button
    Then I should be on the inventory page
    And the login form should no longer be visible

  @smoke @hu_06
  Scenario: TC-02 Customer submits invalid credentials and remains on the login page with an error
    Given I am on the Sauce Demo login page
    When I enter "invalid_user" as username
    And I enter "wrong_password" as password
    And I click the Login button
    Then I should see the error "Epic sadface: Username and password do not match any user in this service"
    And I should remain on the login page
    And the product catalog should not be visible

  @smoke @hu_07
  Scenario: TC-08 Blocked customer is rejected with the blocked-account message and cannot see products
    Given I am on the Sauce Demo login page
    When I enter "locked_out_user" as username
    And I enter "secret_sauce" as password
    And I click the Login button
    Then I should see the error "Epic sadface: Sorry, this user has been locked out."
    And I should remain on the login page
    And the product catalog should not be visible

  @smoke @hu_08
  Scenario Outline: TC-09 Login rejects an empty <missing_field> and keeps the customer outside the inventory
    Given I am on the Sauce Demo login page
    When I enter "<username>" as username
    And I enter "<password>" as password
    And I click the Login button
    Then I should see the error "<message>"
    And I should remain on the login page
    And the product catalog should not be visible

    Examples:
      | missing_field | username      | password     | message                               |
      | username      |               | secret_sauce | Epic sadface: Username is required     |
      | password      | standard_user |              | Epic sadface: Password is required     |
