*** Settings ***
Documentation    To validate that the Add to Cart functionality works correctly for various products,
...              ensuring correct product selection, cart updates, and proper error handling or alerts where applicable.

Library    SeleniumLibrary

*** Keywords ***
Add to cart
    Wait Until Element Is Visible    xpath://a[normalize-space()='Add to cart']
    Click Element    xpath://a[normalize-space()='Add to cart']
    Handle Alert

Validate cart
    [Arguments]    ${phone}
    Wait Until Page Contains   Delete
    Page Should Contain Element    xpath://td[normalize-space()='${phone}']

Place Order
    [Arguments]    ${phone}
    Wait Until Element Is Visible    xpath://td[normalize-space()='${phone}']
    Click Element    xpath://button[normalize-space()='Place Order']

Fill Details
    Wait Until Element Is Visible    name
    Input Text    name    Jeswanth
    Input Text    country    India
    Input Text    city    Tirupati
    Input Text    card    12345678
    Input Text    month    Aug
    Input Text    year    2025

Purchase
    Click Element    xpath://button[normalize-space()='Purchase']

Verify Purchase Confirmation
    Wait Until Element Is Visible    xpath://h2[normalize-space()='Thank you for your purchase!']
    ${thank_you_msg}=    Get Text    xpath://h2[normalize-space()='Thank you for your purchase!']
    Should Be Equal As Strings    ${thank_you_msg}    Thank you for your purchase!
    ${price}=    Get Text    totalp
    Wait Until Element Is Visible    css=.lead.text-muted    10s
    ${confirmation_text}=    Get Text    css=.lead.text-muted
    Log    ${confirmation_text}
    Should Contain    ${confirmation_text}    Amount: ${price} USD
    Should Contain    ${confirmation_text}    Name: Jeswanth