*** Settings ***
Documentation    To validate that the login functionality works correctly for both valid and invalid user credentials,
...              that error handling and navigation meet requirements.

Library    SeleniumLibrary

*** Keywords ***
Verify Home Page Loads
    Create Webdriver    Chrome
    Go To    https://www.demoblaze.com/

Close the Browser
    Close Browser