*** Settings ***
Library  SeleniumLibrary


*** Variables ***
${url}  https://www.google.com/
${browser}  chrome


*** Test Cases ***
InputBox
    Steps


*** Keywords ***
Steps
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    Wait Until Element Is Visible    xpath://textarea[@id='APjFqb']    10s
    Input Text    xpath://textarea[@id='APjFqb']    Amazon
    Sleep    8
    Wait Until Element Is Enabled    xpath://input[@name='btnK' and @class='gNO89b']
    Click Button    xpath://input[@name='btnK' and @class='gNO89b']
    Sleep    3
#    Wait Until Element Is Visible    xpath://input[@name='q']    10s
#    Clear Element Text    xpath://input[@name='q']            # Search box on results page
#    Input Text           xpath://input[@name='q']    Facebook # On results page, the box name is 'q'
#    Sleep    1
#    Click Button    xpath://*[@id="tsf"]/div[1]/div[1]/div[2]/button
#    Sleep    2