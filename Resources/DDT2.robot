*** Settings ***
Library     SeleniumLibrary
Resource    ../Resources/resource.robot
Suite Setup     opening my browser
Suite Teardown  closing my browser
Test Template   Invalid login
*** Test Cases ***      Username        Password
right user wrong pass   hdgd            fsf
right user empty pass   dfsg            ${Empty}


*** Keywords ***
Invalid login
    [Arguments]     ${username}     ${password}
    inputing username    ${username}
    inputing password    ${password}
    click login button
    #Error message should be shown
    Wrong password, error message should be shown