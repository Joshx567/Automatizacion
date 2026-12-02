@hu_04 @isolation
Feature: Browser state isolation between scenarios
  As an automation engineer
  I want each scenario to start without state from the previous scenario
  So that test results do not depend on previous activity

  Scenario: HU-04 Store browser state so the following scenario can verify cleanup
    Given I am on the Sauce Demo login page
    When I store isolation verification values in cookies and browser storage
    Then the isolation verification values should exist in the current browser

  Scenario: HU-04 Start the next scenario with clean storage and cookies in the same browser window
    Given the next isolated scenario has started on the login page
    When I inspect the state left by the previous isolation scenario
    Then no previous cookies or browser storage values should remain
    And I should still be using the original browser window
