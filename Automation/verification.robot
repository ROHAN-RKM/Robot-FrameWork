*** Settings ***
Library     SeleniumLibrary


*** Variables ***
${url}      https://www.flipkart.com/
${browser}      chrome

*** Test Cases ***
Validation
    Open Browser    ${url}      ${browser}
    Wait Until Page Contains    ${url}  #This will make the browser wait until the website opens.
    Maximize Browser Window
    Title Should Be    Online Shopping Site for Mobiles, Electronics, Furniture, Grocery, Lifestyle, Books & More. Best Offers!
    ${input_txt}    Set Variable    xpath://*[@id="container"]/div/div[1]/div/div/div/div/div/div/div/div/div/div[1]/div/div/header/div[1]/div[2]/form/div/div/input
    Element Should Be Enabled    ${input_txt}
    Element Should Be Visible    ${input_txt}
    Sleep    3
    Input Text    xpath://*[@id="container"]/div/div[1]/div/div/div/div/div/div/div/div/div/div[1]/div/div/header/div[1]/div[2]/form/div/div/input   iphone
    Sleep    3
    Press Keys    xpath://*[@id="container"]/div/div[1]/div/div/div/div/div/div/div/div/div/div[1]/div/div/header/div[1]/div[2]/form/div/div/input      CTRL+a
    Press Keys    xpath://*[@id="container"]/div/div[1]/div/div/div/div/div/div/div/div/div/div[1]/div/div/header/div[1]/div[2]/form/div/div/input      BACKSPACE
    Sleep    3
    Input Text    xpath://*[@id="container"]/div/div[1]/div/div/div/div/div/div/div/div/div/div[1]/div/div/header/div[1]/div[2]/form/div/div/input   Samsung
    Sleep    2
    Click Button    xpath://*[@id="container"]/div/div[1]/div/div/div/div/div/div/div/div/div/div[1]/div/div/header/div[1]/div[2]/form/div/button
    Sleep    7
    Close Browser

*** Keywords ***


