*** Settings ***
Library  SeleniumLibrary


*** Variables ***
${url}  https://www.tutorialspoint.com/selenium/practice/buttons.php
${browser}  chrome


*** Test Cases ***
MouseAction
    Steps

*** Keywords ***
Steps
    Open Browser    ${url}     ${browser}
    Maximize Browser Window
    # we use context menu function to have a right click on a buttton
#    Open Context Menu    xpath://button[normalize-space()='Right Click Me']
#    Sleep    3
    # for double click on a button
    Double Click Element    xpath://button[normalize-space()='Double Click Me']
    Sleep    3
    Close Browser

