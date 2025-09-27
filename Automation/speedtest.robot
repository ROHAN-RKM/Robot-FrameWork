*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}  https://testerbud.com/practice-forms
${browser}  chrome


*** Test Cases ***
SpeedTest
    Steps


*** Keywords ***
Steps
    ${speed}        Get Selenium Speed
    #to display in console
    Log To Console    ${speed}
    Open Browser        ${url}      ${browser}
    Maximize Browser Window
    Set Selenium Speed    4

    Input Text    xpath://*[@id="root"]/div[2]/div/div/form/div[3]/div[1]/input    Rohan
    Input Text    xpath://*[@id="root"]/div[2]/div/div/form/div[3]/div[2]/input    Mishra
    Input Text    xpath://*[@id="root"]/div[2]/div/div/form/div[6]/input    rohan@gmail.com

    Close Browser
    ${speed}        Get Selenium Speed
    #to display in console
    Log To Console    ${speed}