*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}      https://testpages.herokuapp.com/styled/basic-html-form-test.html
${browser}      chrome

*** Test Cases ***
Checking check boxes
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    # To set speed/interval of every buttons or actions instead of using sleep after every command.
    # Manually we can use sleep after actions if we want to vary time.
    Set Selenium Speed    3
    Wait Until Element Is Visible    xpath://*[@id="HTMLFormElements"]/table/tbody/tr[5]/td/input[1]
    Select Checkbox    xpath://*[@id="HTMLFormElements"]/table/tbody/tr[5]/td/input[1]
    Unselect Checkbox    xpath://*[@id="HTMLFormElements"]/table/tbody/tr[5]/td/input[3]
    Close Browser

*** Keywords ***