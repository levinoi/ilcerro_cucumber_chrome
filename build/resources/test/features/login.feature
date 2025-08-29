Feature: Login

  @positive
  Scenario: Login with correct data

    Given User launches chrome browser
    When User opens ilcarro home page
    And User clicks on login link
    And User enters correct data
    And User clicks on Yalla button
    Then User verifies SuccessMessage is displayed
    And User quites browser

  @wrongPassword
  Scenario Outline: Login with correct email and wrong password
    Given User launches chrome browser
    When User opens ilcarro home page
    And User clicks on login link
    And User enters correct email and wrong password
      | email   | password   |
      | <email> | <password> |
    And User clicks on Yalla button
    Then User verifies ErrorMessage is displayed
    And User quites browser
    Examples:
      | email | password |
      |      levina.av@gmail.com |     qwert123$32 |
      |      levina.av@gmail.com |     QWERT123$ |
      |      levina.av@gmail.com |     йцук123$ |
      |      levina.av@gmail.com |     Qwert1234 |

