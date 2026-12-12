@bdd @chatby_template_validation
Feature: Chatby validates required template fields

  Background:
    Given I go to url "https://platform-test.chatby.link/Identity/Account/Login?ReturnUrl=%2F"
    When I fill element using css "#Input_Email" with value "${CHATBY_LOGIN_EMAIL}"
    And I fill element using css "#Input_Password" with value "${CHATBY_LOGIN_PASSWORD}"
    And I click on element using css "#login-submit"
    Then I should see the current URL is exactly "https://platform-test.chatby.link/"
    Given I go to url "https://platform-test.chatby.link/Chats/Create"
    Then I should see the page title is exactly "Create chat template"

  Scenario: TC-24-FB-005 Require a template title
    When I click on element using css "button:text-is('View/Edit')"
    Then I should see element using css "#SystemPrompt" is visible
    When I evaluate JavaScript "() => { const prompt = document.querySelector('#SystemPrompt'); prompt.value = '### Dialog instructions ###\nAsk for the guest name. Ask for the email address. Thank the guest after both answers.\n### Extraction rules ###\nStore full_name and email from the guest answers.\n### Dialog Settings ###\n{\"calendar_required\": false}'; prompt.dispatchEvent(new Event('input', { bubbles: true })); }"
    And I clear element using css "#Title"
    And I press "Enter" on element using css "[data-chat-template-save]"
    Then I should see any element using css "[data-valmsg-for='Title'].field-validation-error"
    And I should see the current URL is exactly "https://platform-test.chatby.link/Chats/Create"

  Scenario: TC-25-FB-024 Require a system prompt
    When I fill element using css "#Title" with value "QA Empty Prompt 26112825"
    And I click on element using css "[data-chat-template-save]"
    Then I should see any element using css "[data-valmsg-for='SystemPrompt'].field-validation-error"
    And I should see the current URL is exactly "https://platform-test.chatby.link/Chats/Create"
