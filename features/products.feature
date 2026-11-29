@login_required
Feature: SauceDemo product catalog

  In order to choose products
  As a logged in customer
  I want to see the catalog and the product details

  Background:
    Given I am on the inventory page

  @smoke
  Scenario: TC-03 Products are displayed
    Then I should see the following products:
      | name                              | price  |
      | Sauce Labs Backpack               | $29.99 |
      | Sauce Labs Bike Light             | $9.99  |
      | Sauce Labs Bolt T-Shirt           | $15.99 |
      | Sauce Labs Fleece Jacket          | $49.99 |
      | Sauce Labs Onesie                 | $7.99  |
      | Test.allTheThings() T-Shirt (Red) | $15.99 |

  @smoke
  Scenario: TC-04 Product details are displayed
    When I open the details of "Sauce Labs Backpack"
    Then I should see the details of "Sauce Labs Backpack":
      | name                | price  | description                                                                                                                     |
      | Sauce Labs Backpack | $29.99 | carry.allTheThings() with the sleek, streamlined Sly Pack that melds uncompromising style with unequaled laptop and tablet protection. |
