@smoke @login_required
Feature: Sort the SauceDemo catalog without changing its products
  As a customer comparing products
  I want to sort the catalog by name or price
  So that I can find products in the selected order

  @hu_13
  Scenario Outline: TC-12 Customer sorts all six product names using <option>
    Given I am logged in to SauceDemo
    And the catalog uses the sort option "<initial_option>"
    When I sort the catalog using "<option>"
    Then the product names should be in "<direction>" alphabetical order
    And the catalog should still contain the same six products

    Examples:
      | initial_option | option        | direction  |
      | Name (Z to A)  | Name (A to Z) | ascending  |
      | Name (A to Z)  | Name (Z to A) | descending |

  @hu_14
  Scenario Outline: TC-13 Customer sorts all six product prices using <option>
    Given I am logged in to SauceDemo
    And the catalog uses the sort option "<initial_option>"
    When I sort the catalog using "<option>"
    Then the product prices should be in "<direction>" numeric order
    And the catalog should still contain the same six products

    Examples:
      | initial_option      | option              | direction  |
      | Price (high to low) | Price (low to high) | ascending  |
      | Price (low to high) | Price (high to low) | descending |
