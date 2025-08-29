Feature: HomePage

  @navigate
  Scenario: Verify home page title is displayed
    Given User launches chrome browser
    When User opens ilcarro home page
    Then User verifies home page title is displayed
    And User quites browser