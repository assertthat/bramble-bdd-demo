# language: en
@checkout    
Feature: Delivery options

    Shoppers choose standard, next-day or click & collect delivery.

    @AUTOMATED @regression @WEB-9 
    Scenario: Next-day delivery is hidden after the cut-off
        Given it is 20:05
        When I reach the delivery step of checkout
        Then "Next-day delivery" is not offered

    @AUTOMATED @regression @WEB-9 
    Scenario: Click & collect shows the nearest stores
        When I choose "Click & collect" for the postcode "BS1 4DJ"
        Then I see the 3 nearest stores

