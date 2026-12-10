# language: en
@checkout    @promotions    
Feature: Promo codes

    Shoppers apply a promo code at checkout to get their discount.

    Background: 
        Given my basket total is £40.00 before delivery

    @AUTOMATED @regression @WEB-11 @WEB-19 
    Scenario Outline: Apply a promo code
        When I apply the promo code "<code>"
        Then I see the message "<message>"
        And my basket total is <total>
        Examples:
          | code      | message                 | total  |
          | WELCOME10 | Promo code applied      | £36.00 |
          | SUMMER25  | This code has expired   | £40.00 |
          | NOTACODE  | We don't recognise this | £40.00 |

    @AUTOMATED @regression @WEB-17 
    Scenario: Pressing Enter twice applies the promo code once
        When I type the promo code "WELCOME10"
        And I press Enter twice quickly
        Then my basket total is £36.00
        And the promo code "WELCOME10" is listed once

    @AUTOMATED @regression @WEB-11 @WEB-17 @WEB-19 
    Scenario: Only one promo code per order
        Given I applied the promo code "WELCOME10"
        When I apply the promo code "FREESHIP"
        Then I see the message "Only one promo code can be used per order"
        And my basket total is £36.00
        And the promo code "FREESHIP" is not applied

