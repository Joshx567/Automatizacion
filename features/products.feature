@login_required
Feature: SauceDemo product catalog

  As an authenticated customer
  I want to browse and inspect the product catalog
  So that I can evaluate products before adding them to my cart

  Background:
    Given the authenticated user is on the inventory page

  @smoke @catalog @positive
  Scenario: TC-03 Product catalog displays all available products
    When the user views the product catalog
    Then the inventory page should display the title "Products"
    And the product catalog should display 6 products
    And the product catalog should display the following products:
      | name                              | price  |
      | Sauce Labs Backpack               | $29.99 |
      | Sauce Labs Bike Light             | $9.99  |
      | Sauce Labs Bolt T-Shirt           | $15.99 |
      | Sauce Labs Fleece Jacket          | $49.99 |
      | Sauce Labs Onesie                 | $7.99  |
      | Test.allTheThings() T-Shirt (Red) | $15.99 |

  @smoke @catalog @positive
  Scenario: TC-04 Product detail displays complete product information
    When the user opens the product detail for "Sauce Labs Backpack"
    Then the product detail page should be displayed
    And the product detail should show:
      | name                | price  | description                                                                                                                            |
      | Sauce Labs Backpack | $29.99 | carry.allTheThings() with the sleek, streamlined Sly Pack that melds uncompromising style with unequaled laptop and tablet protection. |
    And the "Add to cart" button should be visible on the product detail page
    And the "Back to products" button should be visible on the product detail page

  @regression @catalog @positive
  Scenario Outline: TC-10 Catalog sorting orders products correctly
    When the user sorts the catalog by "<option>"
    Then the first product in the catalog should be "<first>"
    And the last product in the catalog should be "<last>"

    Examples:
      | option              | first                             | last                              |
      | Name (A to Z)       | Sauce Labs Backpack               | Test.allTheThings() T-Shirt (Red) |
      | Name (Z to A)       | Test.allTheThings() T-Shirt (Red) | Sauce Labs Backpack               |
      | Price (low to high) | Sauce Labs Onesie                 | Sauce Labs Fleece Jacket          |
      | Price (high to low) | Sauce Labs Fleece Jacket          | Sauce Labs Onesie                 |

  @regression @catalog @positive
  Scenario: TC-11 User can return from product detail to the catalog
    When the user opens the product detail for "Sauce Labs Bike Light"
    And the user returns to the product catalog
    Then the user should be on the inventory page
    And the inventory page should display the title "Products"
    And the product catalog should display 6 products
@regression @catalog @positive
Scenario Outline: TC-27 Product detail shows accurate information for multiple products
  Given the authenticated user is on the inventory page
  When the user opens the product detail for "<name>"
  Then the product detail page should be displayed
  And the product detail should show:
    | name   | price   | description   |
    | <name> | <price> | <description> |
  And the "Add to cart" button should be visible on the product detail page

  Examples:
    | name                 | price  | description                                                                                                                            |
    | Sauce Labs Bike Light | $9.99  | A red light isn't the desired state in testing but it sure helps when riding your bike at night. Water-resistant with 3 lighting modes, 1 AAA battery included. |
    | Sauce Labs Onesie     | $7.99  | Rib snap infant onesie for the junior automation engineer in development. Reinforced 3-snap bottom closure, two-needle hemmed sleeved and bottom won't unravel. |
