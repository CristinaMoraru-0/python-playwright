@bdd @chatby_login
Feature: Chatby login
 
  Scenario: Registered user logs in with valid credentials
	Given I go to url "https://platform-test.chatby.link"
	When I fill element using css "#Input_Email" with value "${CHATBY_LOGIN_EMAIL}"
	And I fill element using css "#Input_Password" with value "${CHATBY_LOGIN_PASSWORD}"
	And I click on element using css "#login-submit"
	Then I should see the page title is exactly "Dashboard"
	And I should see the current URL is exactly "https://platform-test.chatby.link/"
	And I should see any element using css "h1:has-text('Dashboard'), h2:has-text('Dashboard'), h3:has-text('Dashboard')"
 
  Scenario: Registered user cannot log in with an invalid password
	Given I go to url "https://platform-test.chatby.link"
	When I fill element using css "#Input_Email" with value "${CHATBY_LOGIN_EMAIL}"
	And I fill element using css "#Input_Password" with value "deliberately-invalid-password"
	And I click on element using css "#login-submit"
	Then I should see the page title is exactly "Portal - Log in"
	And I should see element using css ".validation-summary-errors" contains "Invalid login attempt."


