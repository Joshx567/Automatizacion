@login_required
Feature: SauceDemo checkout

  As an authenticated customer
  I want to complete the checkout process
  So that I can purchase the products in my cart

  Background:
    Given the authenticated user is on the inventory page

  @smoke @checkout @positive
  Scenario: TC-07 Completing an order shows the confirmation page
    When the user adds "Sauce Labs Backpack" to the cart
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

  @regression @checkout @negative
  Scenario Outline: TC-16 Checkout information validation shows required-field errors
    Given the user has "Sauce Labs Backpack" in the cart and is on the checkout information page
    When the user submits the checkout information:
      | first_name   | last_name   | postal_code   |
      | <first_name> | <last_name> | <postal_code> |
    Then the user should be on the checkout information page
    And the checkout error "<error>" should be displayed

    Examples:
      | first_name | last_name | postal_code | error                          |
      |            | Perez     | 00100       | Error: First Name is required  |
      | Juan       |           | 00100       | Error: Last Name is required   |
      | Juan       | Perez     |             | Error: Postal Code is required |

  @regression @checkout @positive
  Scenario: TC-17 Canceling checkout information returns to the cart
    Given the user has "Sauce Labs Backpack" in the cart and is on the checkout information page
    When the user cancels the checkout information
    Then the cart page should be displayed
    And the cart should contain 1 item
    And the cart should show the following item:
      | name                | quantity | price  |
      | Sauce Labs Backpack | 1        | $29.99 |

  @regression @checkout @positive
  Scenario: TC-18 Checkout overview displays payment, shipping, and total information
    Given the user has "Sauce Labs Backpack" in the cart and is on the checkout information page
    When the user submits the checkout information:
      | first_name | last_name | postal_code |
      | Juan       | Perez     | 00100       |
    And the user continues to the checkout overview
    Then the checkout overview page should be displayed
    And the overview should show 1 item
    And the overview payment information should be "SauceCard #31337"
    And the overview shipping information should be "Free Pony Express Delivery!"
    And the overview subtotal should be "Item total: $29.99"
    And the overview tax should be "Tax: $2.40"
    And the overview total should be "Total: $32.39"

  @regression @checkout @positive
  Scenario: TC-19 Finishing an order and returning home resets the shopping state
    Given the user has "Sauce Labs Backpack" in the cart and is on the checkout information page
    When the user submits the checkout information:
      | first_name | last_name | postal_code |
      | Juan       | Perez     | 00100       |
    And the user continues to the checkout overview
    And the user finishes the purchase
    And the user returns home from the checkout complete page
    Then the user should be on the inventory page
    And the inventory page should display the title "Products"
    And the shopping cart badge should not be displayed

  @regression @checkout @positive
  Scenario: TC-24 Canceling from overview returns to the inventory catalog
    Given the user has "Sauce Labs Backpack" in the cart and is on the checkout information page
    When the user submits the checkout information:
      | first_name | last_name | postal_code |
      | Juan       | Perez     | 00100       |
    And the user continues to the checkout overview
    And the user cancels the checkout overview
    Then the user should be on the inventory page
    And the inventory page should display the title "Products"
    And the shopping cart badge should show "1"
