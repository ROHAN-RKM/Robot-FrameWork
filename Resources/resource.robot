*** Settings ***
Library     SeleniumLibrary


*** Variables ***
${url}      https://practicetestautomation.com/practice-test-login/
${browser}      chrome


*** Keywords ***
opening my browser
    Open Browser    ${url}      ${browser}
    Maximize Browser Window

closing my browser
    Close All Browsers

logging into page
    Go To    ${url}

inputing username
    [Arguments]      ${username}
    Input Text    id:username    ${username}
    
inputing password
    [Arguments]     ${password}
    Input Text    id:password   ${password}
    
click login button
    Click Button    xpath://button[@id='submit']
    
logging out
    Click Link    xpath://a[normalize-space()='Log out']
    
        
Error message should be shown
    Page Should Contain    Your username is invalid!


Wrong Username, error message should be shown
    Page Should Contain    Your username is invalid!


Wrong password, error message should be shown
    Page Should Contain    Your password is invalid!


Sucessful login message should be shown
    Page Should Contain    Logged In Successfully