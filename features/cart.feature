@login_required
Feature: SauceDemo cart

  As an authenticated customer
  I want to manage products in my shopping cart
  So that I can control what I intend to purchase

  Background:
    Given the authenticated user is on the inventory page

  @smoke @cart @positive
  Scenario: TC-05 Adding a product from the catalog updates cart state
    When the user adds "Sauce Labs Backpack" to the cart
    Then the shopping cart badge should show "1"
    And the "Remove" button should be visible for "Sauce Labs Backpack" in the catalog
    And the "Add to cart" button should not be visible for "Sauce Labs Backpack" in the catalog

  @smoke @cart @positive
  Scenario: TC-06 Cart page displays the added product details
    When the user adds "Sauce Labs Backpack" to the cart
    And the user opens the cart
    Then the cart page should be displayed
    And the cart should contain 1 item
    And the cart should show the following item:
      | name                | quantity | price  |
      | Sauce Labs Backpack | 1        | $29.99 |
    And the "Checkout" button should be visible on the cart page

  @regression @cart @positive
  Scenario: TC-12 Adding a product from the detail page updates the cart
    When the user opens the product detail for "Sauce Labs Bike Light"
    And the user adds the displayed product to the cart
    Then the shopping cart badge should show "1"
    And the "Remove" button should be visible on the product detail page
    And the "Add to cart" button should not be visible on the product detail page

  @regression @cart @positive
  Scenario: TC-13 Removing a product from the catalog clears the cart badge
    When the user adds "Sauce Labs Backpack" to the cart
    And the user removes "Sauce Labs Backpack" from the catalog
    Then the shopping cart badge should not be displayed
    And the "Add to cart" button should be visible for "Sauce Labs Backpack" in the catalog
    And the "Remove" button should not be visible for "Sauce Labs Backpack" in the catalog

  @regression @cart @positive
  Scenario: TC-14 Removing a product from the cart page leaves the cart empty
    When the user adds "Sauce Labs Backpack" to the cart
    And the user opens the cart
    And the user removes "Sauce Labs Backpack" from the cart
    Then the cart page should be displayed
    And the cart should be empty
    And the shopping cart badge should not be displayed

  @regression @cart @positive
  Scenario: TC-15 Continue Shopping returns the user to the inventory catalog
    When the user adds "Sauce Labs Backpack" to the cart
    And the user opens the cart
    And the user continues shopping
    Then the user should be on the inventory page
    And the inventory page should display the title "Products"
    And the shopping cart badge should show "1"

  @regression @cart @positive
  Scenario: TC-25 Adding two products updates the cart badge and cart contents
    When the user adds "Sauce Labs Backpack" to the cart
    And the user adds "Sauce Labs Bike Light" to the cart
    And the user opens the cart
    Then the cart page should be displayed
    And the cart should contain 2 item
    And the cart should contain "Sauce Labs Backpack"
    And the cart should contain "Sauce Labs Bike Light"
    And the shopping cart badge should show "2"

  @regression @cart @positive
  Scenario: TC-26 Removing a product from the detail page updates cart state
    When the user opens the product detail for "Sauce Labs Backpack"
    And the user adds the displayed product to the cart
    And the user removes the displayed product from the cart
    Then the shopping cart badge should not be displayed
    And the "Add to cart" button should be visible on the product detail page
    And the "Remove" button should not be visible on the product detail page
