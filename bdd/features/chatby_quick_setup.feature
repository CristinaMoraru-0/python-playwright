@bdd @chatby_quick_setup
Feature: Chatby Quick Setup

  Background:
    Given I go to url "https://platform-test.chatby.link/Identity/Account/Login?ReturnUrl=%2F"
    When I fill element using css "#Input_Email" with value "${CHATBY_LOGIN_EMAIL}"
    And I fill element using css "#Input_Password" with value "${CHATBY_LOGIN_PASSWORD}"
    And I click on element using css "#login-submit"
    Then I should see the current URL is exactly "https://platform-test.chatby.link/"
    When I click on element using css "nav a:has-text('Quick Setup')"
    Then I should see the current URL contains "/QuickSetup"
    And I should see element using css "#quick-setup-message-input" is visible

  Scenario: TC-11-FB-071 Open Quick Setup
    Then I should see any element using css ":text('Please describe the purpose of the chat, or choose one of the ready-made templates below.')"
    And I should see any element using css ":text-is('System Templates')"
    And I should see any element using css ":text-is('General - Contact request')"
    And I should see element using css "input[type=file]" is hidden

  Scenario: TC-19-FB-071 Start a fresh wizard after leaving
    When I fill element using css "#quick-setup-message-input" with value "Create an intake chat for QA Reset 26112819."
    And I click on element using css "[data-quick-setup-send]"
    Then I should see any element using css "[data-quick-setup-transcript] :text('QA Reset 26112819')"
    And I should see any element using css "[data-quick-setup-transcript] .assistant:not([data-quick-setup-message='Initial']):not(.template-list) p"
    When I click on element using css "nav a:has-text('Dashboard')"
    Then I should see the current URL is exactly "https://platform-test.chatby.link/"
    When I click on element using css "nav a:has-text('Quick Setup')"
    Then I should see the current URL contains "/QuickSetup"
    And I should see any element using css ":text('Please describe the purpose of the chat, or choose one of the ready-made templates below.')"
    And I should see any element using css ":text-is('General - Contact request')"
    And I should not see any element using css ":text('QA Reset 26112819')"

  Scenario: TC-15-FB-071 Decline setup creation
    When I wait for load state "load"
    And I click on element using css "[data-quick-setup-template-id]:has-text('General - Contact request')"
    Then I should see any element using css "[data-quick-setup-message='TemplateSelection']:has-text('General - Contact request')"
    And I should see any element using css "[data-quick-setup-transcript] [data-quick-setup-message='AgentReply'] p:text-matches('title|name|called', 'i')"
    When I fill element using css "#quick-setup-message-input" with value "QA Setup 26112815"
    And I click on element using css "[data-quick-setup-send]"
    Then I should see any element using css "[data-quick-setup-transcript] .assistant p:text-matches('confirm|create', 'i'):has-text('QA Setup 26112815')"
    When I fill element using css "#quick-setup-message-input" with value "No, do not create it."
    And I click on element using css "[data-quick-setup-send]"
    Then I should see any element using css "[data-quick-setup-transcript] :text-is('No, do not create it.')"
    And I should see any element using css "[data-quick-setup-transcript] article:has-text('No, do not create it.') ~ article.assistant p"
    Given I go to url "https://platform-test.chatby.link/Chats"
    Then I should see the current URL is exactly "https://platform-test.chatby.link/Chats"
    And I should not see any element using css ":text-is('QA Setup 26112815')"
