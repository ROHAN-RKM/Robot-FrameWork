*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}  https://testerbud.com/practice-forms
${browser}  chrome


*** Test Cases ***
Implicit waits
    Steps


*** Keywords ***
Steps
    Open Browser        ${url}      ${browser}
    Maximize Browser Window
    #implicit wait makes the process wait for the specific duration on the line due to which the test fails
    ${wait}         Get Selenium Implicit Wait
    Log To Console    ${wait}
    Set Selenium Implicit Wait    6
    ${wait}         Get Selenium Implicit Wait
    Log To Console    ${wait}
    Input Text    xpath://*[@id="root"]/div[2]/div/div/form/div[3]/div[1]/input    Rohan
    Input Text    xpath://*[@id="root"]/div[2]/div/div/form/div[3]/div[2]/input    Mishra
    Input Text    xpath://*[@id="root"]/div[2]/div/div/form/div[6]/input    rohan@gmail.com

    Close Browser