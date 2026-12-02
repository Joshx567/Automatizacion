Feature: SauceDemo login

  As a registered SauceDemo customer
  I want the login form to authenticate valid users and reject invalid ones
  So that only authorized users can access the product catalog

  Background:
    Given the user is on the Sauce Demo login page

  @smoke @login @positive
  Scenario: TC-01 Successful login displays the product catalog
    When the user logs in with username "standard_user" and password "secret_sauce"
    Then the user should be on the inventory page
    And the inventory page should display the title "Products"
    And the product catalog should display 6 products
    And the shopping cart icon should be visible

  @smoke @login @negative
  Scenario Outline: TC-02 Invalid login keeps the user on the login page
    When the user logs in with username "<username>" and password "<password>"
    Then the user should remain on the login page
    And the login button should be visible
    And the login error "<error>" should be displayed
    And the inventory page should not be displayed

    Examples:
      | username        | password       | error                                                                     |
      | invalid_user    | wrong_password | Epic sadface: Username and password do not match any user in this service |
      | locked_out_user | secret_sauce   | Epic sadface: Sorry, this user has been locked out.                       |

  @regression @login @negative
  Scenario: TC-08 Login fails when username is missing
    When the user logs in with username "" and password "secret_sauce"
    Then the user should remain on the login page
    And the login button should be visible
    And the login error "Epic sadface: Username is required" should be displayed
    And the inventory page should not be displayed

  @regression @login @negative
  Scenario: TC-09 Login fails when password is missing
    When the user logs in with username "standard_user" and password ""
    Then the user should remain on the login page
    And the login button should be visible
    And the login error "Epic sadface: Password is required" should be displayed
    And the inventory page should not be displayed
