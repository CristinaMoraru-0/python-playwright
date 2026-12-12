@bdd @nop_registration
Feature: nopCommerce registration validates required names

  Background:
    Given I go to url "https://nop-qa.portnov.com/register"
    When I fill element using css "#Email" with value "required-name-qa@example.com"
    And I fill element using css "#Password" with value "12345Abc"
    And I fill element using css "#ConfirmPassword" with value "12345Abc"

  Scenario: OAV-TC-02 First name is required
    When I clear element using css "#FirstName"
    And I fill element using css "#LastName" with value "Moraru"
    And I click on element using css "#register-button"
    Then I should see element using css "[data-valmsg-for='FirstName']" is visible
    And I should see element using css "[data-valmsg-for='FirstName']" contains "First name is required."
    And I should see the current URL is exactly "https://nop-qa.portnov.com/register"

  Scenario: OAV-TC-03 Last name is required
    When I fill element using css "#FirstName" with value "Cristina"
    And I clear element using css "#LastName"
    And I click on element using css "#register-button"
    Then I should see element using css "[data-valmsg-for='LastName']" is visible
    And I should see element using css "[data-valmsg-for='LastName']" contains "Last name is required."
    And I should see the current URL is exactly "https://nop-qa.portnov.com/register"
