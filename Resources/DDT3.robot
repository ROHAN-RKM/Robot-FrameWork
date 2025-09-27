*** Settings ***
Library     SeleniumLibrary

Resource    ../Resources/resource.robot
Library     DataDriver      ../Resources/Invalid_Login.xlsx
Suite Setup     opening my browser
Suite Teardown  closing my browser
Test Template   Invalid
*** Test Cases ***
LoginTestUsingExcel     using   ${username} and ${password}

*** Keywords ***
Invalid
     [Arguments]     ${username}     ${password}
    inputing username    ${username}
    inputing password    ${password}
    click login button
    Error message should be shown