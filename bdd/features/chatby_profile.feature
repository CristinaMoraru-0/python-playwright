@bdd @chatby_profile
Feature: Chatby profile access

  Scenario: TC-09-FB-035 Require sign in for Profile
    Given I go to url "https://platform-test.chatby.link/Profile/Main"
    Then I should see the current URL contains "/Identity/Account/Login"
    And I should see the page title is exactly "Portal - Log in"
    And I should see element using css "#login-submit" is visible
