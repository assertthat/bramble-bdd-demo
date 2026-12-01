# language: en
@returns    
Feature: Start a return

    Customers start a return online from My orders within 30 days of delivery.

    @MANUAL @WEB-13 @WEB-19 
    Scenario: Start a return for a recent order
        Given an order was delivered 10 days ago
        When I start a return for the "Linen tea towel" with the reason "Changed my mind"
        And I choose drop-off at a parcel shop
        Then I receive a returns label PDF by email

    @MANUAL @WEB-13 @WEB-18 @WEB-19 
    Scenario: The return window counts from the delivery date
        Given an order was placed 35 days ago and delivered 25 days ago
        When I open the order in My orders
        Then I can start a return

