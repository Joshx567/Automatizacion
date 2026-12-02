@login_required
Feature: SauceDemo navigation and session

  As an authenticated customer
  I want navigation and session controls to behave predictably
  So that I can manage my session and recover a clean application state

  Background:
    Given the authenticated user is on the inventory page

  @regression @menu @positive
  Scenario: TC-20 Logout returns the user to the login page
    When the user logs out from the side menu
    Then the user should be on the Sauce Demo login page
    And the login button should be visible
    And the inventory page should not be displayed

  @regression @menu @positive
  Scenario: TC-21 Reset App State clears the cart badge
    When the user adds "Sauce Labs Backpack" to the cart
    And the user resets the application state from the side menu
    Then the shopping cart badge should not be displayed
    And the "Add to cart" button should be visible for "Sauce Labs Backpack" in the catalog

  @regression @menu @positive
  Scenario: TC-22 About menu opens the Sauce Labs website
    When the user opens the About link from the side menu
    Then the user should be redirected to the Sauce Labs website "https://saucelabs.com/"
