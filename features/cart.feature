@login_required
Feature: SauceDemo cart

  In order to manage my selected products
  As a logged in customer
  I want to add products and see them in the cart

  @smoke
  Scenario: TC-05 Adding Sauce Labs Backpack to an empty cart shows a count of one and a Remove button
    Given I am logged in to SauceDemo
    And my cart is empty
    When I add "Sauce Labs Backpack" to the cart
    Then the cart badge should show "1"
    And the Remove button should be visible for "Sauce Labs Backpack"

  @smoke
  Scenario: TC-06 Customer opens the cart and finds the Sauce Labs Backpack added from the catalog
    Given I am logged in to SauceDemo
    And my cart is empty
    When I add "Sauce Labs Backpack" to the cart
    And I go to the cart page
    Then the cart should contain "Sauce Labs Backpack"
