@login_required
Feature: SauceDemo product catalog

  In order to choose products
  As a logged in customer
  I want to see the catalog and the product details

  @smoke @hu_11
  Scenario: TC-03 Authenticated customer opens the catalog and sees all six products with their prices
    Given I am logged in to SauceDemo
    When I open the product catalog
    Then the catalog should contain exactly 6 different products
    And I should see the following products:
      | name                              | price  |
      | Sauce Labs Backpack               | $29.99 |
      | Sauce Labs Bike Light             | $9.99  |
      | Sauce Labs Bolt T-Shirt           | $15.99 |
      | Sauce Labs Fleece Jacket          | $49.99 |
      | Sauce Labs Onesie                 | $7.99  |
      | Test.allTheThings() T-Shirt (Red)  | $15.99 |

  @smoke @hu_12
  Scenario: TC-04 Customer opens Sauce Labs Backpack and sees its name, price and description
    Given I am logged in to SauceDemo
    When I open the details of "Sauce Labs Backpack"
    Then I should see the details of "Sauce Labs Backpack":
      | name                | price  | description                                                                                                                     |
      | Sauce Labs Backpack | $29.99 | carry.allTheThings() with the sleek, streamlined Sly Pack that melds uncompromising style with unequaled laptop and tablet protection. |
