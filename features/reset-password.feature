# language: en
@accounts    
Feature: Reset password

    Customers who forget their password reset it with a link sent by email.

    @AUTOMATED @regression @WEB-6 
    Scenario: Reset the password with a valid link
        Given I requested a password reset for "alex.morgan@example.com"
        When I open the reset link within 60 minutes
        And I set the new password "Bramble2027!"
        Then I can log in with the new password

    @AUTOMATED @regression @WEB-6 
    Scenario: An expired reset link is rejected
        Given I requested a password reset 61 minutes ago
        When I open the reset link
        Then I see the message "This link has expired"

    @AUTOMATED @regression @WEB-6 
    Scenario: A reset link can only be used once
        Given I already reset my password with a link
        When I open the same link again
        Then I see the message "This link has already been used"

