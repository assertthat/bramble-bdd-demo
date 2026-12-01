# language: en
@accounts    
Feature: Sign up

    New customers create an account with their email address so they can check out faster next time.

    Background: 
        Given I am on the sign-up page

    @AUTOMATED @smoke @WEB-4 
    Scenario: Sign up with a new email address
        When I enter the email "alex.morgan+new@example.com"
        And I enter the password "Bramble2026!"
        And I submit the sign-up form
        Then I see the "My account" page
        And a verification email is sent to "alex.morgan+new@example.com"

    @AUTOMATED @regression @WEB-4 
    Scenario: Sign-up rejects an email that is already registered
        When I enter the email "alex.morgan@example.com"
        And I enter the password "Bramble2026!"
        And I submit the sign-up form
        Then I see the message "An account with this email already exists"

    @AUTOMATED @regression @WEB-4 
    Scenario Outline: Sign-up enforces the password rules
        When I enter the email "sam.lee@example.com"
        And I enter the password "<password>"
        And I submit the sign-up form
        Then I see the message "<message>"
        Examples:
          | password   | message                     |
          | abc123     | Use at least 10 characters  |
          | abcdefghij | Include at least one number |

