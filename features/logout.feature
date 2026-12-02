@smoke @hu_09 @login_required
Feature: Close the authenticated SauceDemo session
  As a registered customer
  I want to sign out from the application menu
  So that my authenticated session ends

  Scenario: TC-10 Customer signs out from the inventory and returns to the login form
    Given I am logged in to SauceDemo
    When I open the application menu
    And I select Logout
    Then I should remain on the login page
    And the username and password fields should be visible
    And the product catalog should not be visible
