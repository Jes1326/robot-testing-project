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
Adding a product to cart
    HomePage.Valid Loging In    ${user-name}    ${pass-word}
    Select product to shop    ${Phone}
    Add to cart

Validating Cart
    HomePage.Valid Loging In    ${user-name}    ${pass-word}
    Go to Cart
    Validate cart    ${Phone}

