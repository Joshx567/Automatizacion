Feature: SauceDemo login

  In order to access the store
  As a registered customer
  I want to log in with valid and invalid credentials

  Background:
    Given I am on the Sauce Demo login page

  @smoke
  Scenario: TC-01 Successful login
    When I enter "standard_user" as username
    And I enter "secret_sauce" as password
    And I click the Login button
    Then I should be on the inventory page

  @smoke
  Scenario: TC-02 Login with invalid credentials
    When I enter "invalid_user" as username
    And I enter "wrong_password" as password
    And I click the Login button
    Then I should see the error "Epic sadface: Username and password do not match any user in this service"
