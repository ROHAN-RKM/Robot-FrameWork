*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}  https://demo.automationtesting.in/Alerts.html
${browser}  chrome


*** Test Cases ***
alert window
    Steps


*** Keywords ***
Steps
    Open Browser        ${url}      chrome
    Maximize Browser Window
    Click Link    xpath://a[normalize-space()='Alert with OK & Cancel']
    Sleep    2
    Click Button    xpath://button[@class='btn btn-primary']
    Sleep    4
    #To handle alert menu of the browser
#    Handle Alert    accept   ----> To click on ok button or to accept the alert menu.
#    Handle Alert    Dismiss  ----> To click on cancel button or to reject the alert menu.
    Alert Should Be Present     Press a Button !
    Sleep    4
    Close Browser