# language: en
@checkout    @payments    
Feature: Card payment

    Shoppers pay by debit or credit card at checkout, with 3-D Secure when the bank asks for it.

    Background: 
        Given my basket contains 1 "Stoneware mug" at £12.00
        And I am on the payment step of checkout

    @AUTOMATED @smoke @WEB-8 
    Scenario Outline: Pay with an accepted card type
        When I pay with a valid <card> card
        Then the order is confirmed
        And I receive an order confirmation email
        Examples:
          | card       |
          | Visa       |
          | Mastercard |
          | Amex       |

    @AUTOMATED @regression @WEB-16 @WEB-19 @WEB-8 
    Scenario: Complete a 3-D Secure challenge
        When I pay with a card that requires 3-D Secure
        And I complete the 3-D Secure challenge
        Then the order is confirmed

    @AUTOMATED @regression @WEB-8 
    Scenario: A declined card keeps the basket
        When I pay with a card the bank declines
        Then I see the bank's reason "Insufficient funds"
        And my basket still contains 1 "Stoneware mug"

