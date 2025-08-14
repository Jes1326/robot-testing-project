*** Settings ***
Documentation    To validate that the Add to Cart functionality works correctly for various products,
...              ensuring correct product selection, cart updates, and proper error handling or alerts where applicable.

Library    SeleniumLibrary
Test Setup    Verify Home Page Loads
Test Teardown    Close The Browser
Resource    ../Resources/common.robot
Resource    ../Pages/ShopPage.robot
Resource    ../Pages/HomePage.robot
Resource    ../Pages/CartPage.robot
Resource    Resources/Resources.robot

*** Variables ***
${user-name}    Jes1326
${pass-word}    Jes1326
${Phone}    HTC One M9

*** Test Cases ***
Placing Order
    HomePage.Valid Loging In    ${user-name}    ${pass-word}
    ShopPage.Select product to shop    ${Phone}
    CartPage.Add to cart
    HomePage.Go to Cart
    CartPage.Place Order    ${Phone}
    CartPage.Fill Details
    CartPage.Purchase
    Verify Purchase Confirmation