*** Settings ***
Documentation    To validate that the login functionality works correctly for both valid and invalid user credentials, 
...              that error handling and navigation meet requirements.

Library    SeleniumLibrary
Test Setup    Verify Home Page Loads
Test Teardown    Close The Browser
Resource    ../Resources/common.robot
Resource    ../Pages/HomePage.robot
Resource    Resources/Resources.robot

*** Variables ***
${validuser-name}    Jes1326
${validpass-word}    Jes1326
${Invaliduser-name}    Jesshu
${Invalidpass-word}    1234

*** Test Cases ***

Valid Loging In
    HomePage.Valid Loging In    ${validuser-name}    ${validpass-word}
    
InValid Loging In
    HomePage.InValid Loging In   ${Invaliduser-name}    ${Invalidpass-word}