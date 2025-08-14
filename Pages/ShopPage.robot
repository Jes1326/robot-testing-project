*** Settings ***
Documentation    To validate that the Add to Cart functionality works correctly for various products,
...              ensuring correct product selection, cart updates, and proper error handling or alerts where applicable.

Library    SeleniumLibrary
Library    String

*** Keywords ***
Select product
    [Arguments]    ${phone}
    Click Element    xpath://a[normalize-space()='${phone}']

Select product to shop
    [Arguments]    ${phone}
    @{PhoneList}=    Get Webelements    xpath://h4[@class='card-title']
    FOR    ${element}    IN    @{PhoneList}
        ${text}=    Get Text    ${element}
        ${text}=    Strip String    ${text}
        IF    '${text}' == '${phone}'
            Click Element    xpath://a[normalize-space()='${phone}']
            Exit For Loop
        END
    END
         