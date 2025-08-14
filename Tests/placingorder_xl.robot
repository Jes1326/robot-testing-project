*** Settings ***
Documentation    To validate that the Add to Cart functionality works correctly for various products,
...              ensuring correct product selection, cart updates, and proper error handling or alerts where applicable.

Library    SeleniumLibrary
Library    DataDriver    file=../Resources/data.csv    encoding=utf_8    dialect=unix
Test Setup    Verify Home Page Loads
Test Teardown    Close The Browser
Resource    ../Resources/common.robot
Test Template    Placing Order

*** Test Cases ***
Login with
    Placing Order    ${user-name}    ${pass-word}    ${Phone}

*** Keywords ***
Placing Order
    [Arguments]    ${user-name}    ${pass-word}    ${Phone}
    Click Element    xpath://a[contains(text(),'Log in')]
    Wait Until Element Is Visible    loginusername
    Input Text    loginusername   ${user-name}
    Input Password    loginpassword    ${pass-word}
    Click Button    xpath://button[normalize-space()='Log in']
    Wait Until Element Is Visible    nameofuser
    Element Text Should Be    nameofuser    Welcome ${user-name}
    @{PhoneList}=    Get Webelements    xpath://h4[@class='card-title']
    FOR    ${element}    IN    @{PhoneList}
        ${text}=    Get Text    ${element}
        ${text}=    Strip String    ${text}
        IF    '${text}' == '${Phone}'
            Click Element    xpath://a[normalize-space()='${Phone}']
            Exit For Loop
        END
    END
    Wait Until Element Is Visible    xpath://a[normalize-space()='Add to cart']
    Click Element    xpath://a[normalize-space()='Add to cart']
    Handle Alert
    Click Element    cartur
    Wait Until Element Is Visible    xpath://td[normalize-space()='${Phone}']
    Click Element    xpath://button[normalize-space()='Place Order']
    Wait Until Element Is Visible    name
    Input Text    name    Jeswanth
    Input Text    country    India
    Input Text    city    Tirupati
    Input Text    card    12345678
    Input Text    month    Aug
    Input Text    year    2025
    Click Element    xpath://button[normalize-space()='Purchase']
    Wait Until Element Is Visible    xpath://h2[normalize-space()='Thank you for your purchase!']
    ${thank_you_msg}=    Get Text    xpath://h2[normalize-space()='Thank you for your purchase!']
    Should Be Equal As Strings    ${thank_you_msg}    Thank you for your purchase!
    ${price}=    Get Text    totalp
    Wait Until Element Is Visible    css=.lead.text-muted    10s
    ${confirmation_text}=    Get Text    css=.lead.text-muted
    Log    ${confirmation_text}
    Should Contain    ${confirmation_text}    Amount: ${price} USD
    Should Contain    ${confirmation_text}    Name: Jeswanth