*** Settings ***
Documentation    To validate that the login functionality works correctly for both valid and invalid user credentials,
...              that error handling and navigation meet requirements.

Library    SeleniumLibrary

*** Keywords ***
Valid Loging In
    [Arguments]    ${username}    ${password}
    Click Element    xpath://a[contains(text(),'Log in')]
    Wait Until Element Is Visible    loginusername
    Input Text    loginusername   ${username}
    Input Password    loginpassword    ${password}
    Click Button    xpath://button[normalize-space()='Log in']
    Wait Until Element Is Visible    nameofuser
    Element Text Should Be    nameofuser    Welcome ${username}
    
Logging In&Out
    [Arguments]    ${username}    ${password}
    Click Element    xpath://a[contains(text(),'Log in')]
    Wait Until Element Is Visible    loginusername
    Input Text    loginusername   ${username}
    Input Password    loginpassword    ${password}
    Click Button    xpath://button[normalize-space()='Log in']
    Wait Until Element Is Visible    nameofuser
    Element Text Should Be    nameofuser    Welcome ${username}
    Wait Until Element Is Visible    xpath://a[contains(text(),'Log out')]
    Click Element    xpath://a[contains(text(),'Log out')]

InValid Loging In
    [Arguments]    ${Invalidusername}    ${Invalidpassword}
    Click Element    xpath://a[contains(text(),'Log in')]
    Wait Until Element Is Visible    loginusername
    Input Text    loginusername   ${Invalidusername}
    Input Password    loginpassword    ${Invalidpassword}
    Click Button    xpath://button[normalize-space()='Log in']
    Alert Should Be Present    User does not exist.

Go to Cart
    Click Element    cartur
