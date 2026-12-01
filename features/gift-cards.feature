# language: en
@checkout    @payments    
Feature: Gift cards

    Shoppers pay for all or part of an order with a gift card.

    @MANUAL @WEB-12 @WEB-19 
    Scenario: Pay the whole order with a gift card
        Given I have a gift card with a balance of £50.00
        And my basket total is £30.00
        When I apply the gift card
        Then the order is confirmed
        And the gift card balance is £20.00

    @MANUAL @WEB-12 @WEB-19 
    Scenario: Combine a gift card with a card payment
        Given I have a gift card with a balance of £10.00
        And my basket total is £30.00
        When I apply the gift card
        And I pay the remaining £20.00 with a valid Visa card
        Then the order is confirmed

