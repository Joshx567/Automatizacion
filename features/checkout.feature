@login_required
Feature: SauceDemo checkout

  In order to buy the selected products
  As a logged in customer
  I want to complete the checkout process

  Background:
    Given I am on the inventory page

  @smoke
  Scenario: TC-07 Complete an order
    When I add "Sauce Labs Backpack" to the cart
    And I go to the cart page
    And I proceed to checkout
    And I complete the checkout information with:
      | first_name  | Juan  |
      | last_name   | Perez |
      | postal_code | 00100 |
    And I click Continue
    Then I should be on the checkout overview page
    When I click Finish
    Then I should see the confirmation "Thank you for your order!"
