@smoke @hu_10
Feature: Inventory access requires an authenticated session
  As an unauthenticated visitor
  I want protected inventory routes to require sign-in
  So that I cannot access the catalog without an active session

  Scenario: TC-11 Unauthenticated visitor cannot access inventory through its direct URL
    Given I am on the Sauce Demo login page
    When I visit the protected inventory URL directly
    Then I should remain on the login page
    And the username and password fields should be visible
    And the product catalog should not be visible

  @login_required
  Scenario: TC-11 Former customer cannot reopen the inventory URL after signing out
    Given I am logged in to SauceDemo
    When I open the application menu
    And I select Logout
    And I visit the protected inventory URL directly
    Then I should remain on the login page
    And the username and password fields should be visible
    And the product catalog should not be visible
