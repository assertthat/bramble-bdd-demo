# language: en
@payments    @returns    
Feature: Refunds

    Refunds go back to the payment method the customer used.

    @MANUAL @WEB-14 @WEB-19 
    Scenario: Refund a card payment
        Given a return paid by Visa arrived at the warehouse
        When the return is processed
        Then the refund is issued to the Visa card within 2 working days

    @MANUAL @WEB-14 @WEB-19 
    Scenario: Refund the gift card part of a payment
        Given a return paid with £10.00 of gift card and £20.00 by Visa arrived at the warehouse
        When the return is processed
        Then £20.00 is refunded to the Visa card
        And a new gift card for £10.00 is emailed to the customer

