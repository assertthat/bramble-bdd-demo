# language: en
@checkout    
Feature: Basket

    Shoppers add products to their basket and change quantities before checking out.

    Background: 
        Given the product "Linen tea towel" has 3 in stock

    @AUTOMATED @smoke @WEB-7 
    Scenario: Add an item to the basket
        When I add 1 "Linen tea towel" to the basket
        Then the basket badge shows 1

    @AUTOMATED @regression @WEB-7 
    Scenario: The quantity cannot exceed the stock
        When I add 5 "Linen tea towel" to the basket
        Then the basket contains 3 "Linen tea towel"
        And I see the message "Only 3 left in stock"

    @AUTOMATED @regression @WEB-7 
    Scenario: The basket is kept between sessions
        Given I am logged in as "alex.morgan@example.com"
        And I add 2 "Linen tea towel" to the basket
        When I log out and log in again
        Then the basket contains 2 "Linen tea towel"

