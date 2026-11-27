Feature: As a cucumber beginner
         I want to learn how to work with tables
         so I will become an expert very soon

Scenario: Calculate summation of a list of integer numbers
    Given a list of integer numbers
        |A|25  |
        |B|1500|
        |C|580 |
        |D|600 |
    When I calculate the sum of them
    Then I will get 2705

Scenario: Calculate summation of a list of integer numbers
    Given a list of integer numbers
        |A|255 |
        |B|150 |
        |C|500 |
        |D|600 |
    When I calculate the sum of them
    Then I will get 1505


 Scenario Outline: Correct City Population
   Given the "<city>" abreviation 
   When the full name  for the city is "<fullname>"
   Then the population is "<habitants>" 
 
   Examples:
   | city |  fullname      |  habitants |
   | CBB  |  Cochabamba    |  2189198   |
   | SCZ  |  Santa Cruz    |  3203398   |
   | LPZ  |  La Paz        |  1340048   |
   | POT  |  Potosi        |  269180    |

