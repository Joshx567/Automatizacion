Feature: Math Operations
  In order to avoid silly mistakes
  As a math student
  I want to practice mathematical operations

  Scenario: Add two numbers
    Given I have entered 50 into the calculator
    And I have entered 70 into the calculator
    When I press add
    Then The result should be 120 on the screen

  Scenario: Add two numbers
    Given I have entered 70 into the calculator
    And I have entered 70 into the calculator
    When I press add
    Then The result should be 140 on the screen

  @onlyThis
  Scenario: Multiply two numbers
    Given I have entered 5 into the calculator
    And I have entered 7 into the calculator
    When I press multiply
    Then The result should be 35 on the screen

  Scenario: Calculate the square root of a number
    Given I have entered 25 into the calculator
    When I press sqrt
    Then The result should be 5 on the screen

  Scenario: Calculate the square of a number
    Given I have entered 7 into the calculator
    When I press square
    Then The result should be 49 on the screen
