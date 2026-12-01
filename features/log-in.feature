# language: en
@accounts    
Feature: Log in

    Returning customers log in to see their orders and saved details.

    Background: 
        Given a customer account exists for "alex.morgan@example.com"
        And I am on the log-in page

    @AUTOMATED @smoke @WEB-5 
    Scenario: Log in with valid credentials
        When I log in as "alex.morgan@example.com" with the password "Bramble2026!"
        Then I see the "My account" page

    @AUTOMATED @regression @security @WEB-5 
    Scenario: Wrong password shows a generic error
        When I log in as "alex.morgan@example.com" with the password "wrong-password"
        Then I see the message "Your email or password is incorrect"
        And the message does not say whether the email is registered

    @AUTOMATED @regression @security @WEB-5 
    Scenario: Five failed attempts lock the account
        When I log in with a wrong password 5 times
        Then I see the message "Your account is locked for 15 minutes"
        And I cannot log in with the correct password until the lock expires

