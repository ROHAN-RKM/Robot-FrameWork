*** Settings ***
Library     SeleniumLibrary
Resource    ../Resources/resource.robot
Suite Setup     opening my browser
Suite Teardown  closing my browser
Test Template   Invalid login
*** Test Cases ***      Username        Password
right user right pass   student         Password123


*** Keywords ***
Invalid login
    [Arguments]     ${username}     ${password}
    inputing username    ${username}
    inputing password    ${password}
    click login button
    Sucessful login message should be shown