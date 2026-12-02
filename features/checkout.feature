@login_required
Feature: SauceDemo checkout

  In order to buy the selected products
  As a logged in customer
  I want to complete the checkout process

  @smoke
  Scenario: TC-07 Customer buys Sauce Labs Backpack with valid customer information and receives confirmation
    Given I am logged in to SauceDemo
    And my cart is empty
    When I add "Sauce Labs Backpack" to the cart
    And I go to the cart page
    And I start checkout from the cart
    And I enter the following customer information for checkout:
      | first_name  | Juan  |
      | last_name   | Perez |
      | postal_code | 00100 |
    And I continue to the order overview
    And I confirm the purchase
    Then I should be on the completed order page
    And I should see the confirmation "Thank you for your order!"
