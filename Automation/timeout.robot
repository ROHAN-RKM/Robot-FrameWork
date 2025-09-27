*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}  https://testerbud.com/practice-forms
${browser}  chrome


*** Test Cases ***
Timeout
    Steps


*** Keywords ***
Steps
    Open Browser        ${url}      ${browser}
    Maximize Browser Window
    Set Selenium Timeout    10    #to vary the timeout time
    #timeout function
    Wait Until Page Contains    Automate Web Forms      # This will find the text on the page..and if not and the default time passes it  will fail the case

    Input Text    xpath://*[@id="root"]/div[2]/div/div/form/div[3]/div[1]/input    Rohan
    Input Text    xpath://*[@id="root"]/div[2]/div/div/form/div[3]/div[2]/input    Mishra
    Input Text    xpath://*[@id="root"]/div[2]/div/div/form/div[6]/input    rohan@gmail.com

    Close Browser