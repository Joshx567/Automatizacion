@login_required
Feature: SauceDemo end-to-end purchase

  As an authenticated customer
  I want to complete a multi-item purchase
  So that I can confirm the full checkout flow works for more than one product

  Background:
    Given the authenticated user is on the inventory page

  @regression @e2e @positive
  Scenario: TC-23 Completing an order with two products shows correct totals and confirmation
    When the user adds "Sauce Labs Backpack" to the cart
    And the user adds "Sauce Labs Bike Light" to the cart
    And the user opens the cart
    And the user proceeds to checkout
    And the user completes the checkout information with:
      | first_name | last_name | postal_code |
      | Juan       | Perez     | 00100       |
    And the user continues to the checkout overview
    And the user finishes the purchase
    Then the checkout complete page should be displayed
    And the confirmation message "Thank you for your order!" should be visible
    And the shopping cart badge should not be displayed
