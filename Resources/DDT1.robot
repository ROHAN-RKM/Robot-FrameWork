*** Settings ***
Library     SeleniumLibrary
Resource    ../Resources/resource.robot
Suite Setup     opening my browser
Suite Teardown  closing my browser
Test Template   Invalid login
*** Test Cases ***      Username        Password
wrong user right pass   hdgd            Password123
empty user right pass   ${Empty}        Password123
wrong user wrong pass   hfhw            hfhf


*** Keywords ***
Invalid login
    [Arguments]     ${username}     ${password}
    inputing username    ${username}
    inputing password    ${password}
    click login button
    Error message should be shown
    #Wrong Username, error message should be shown
    #Wrong password, error message should be shown