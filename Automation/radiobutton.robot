*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}      https://letcode.in/radio
${browser}      chrome

*** Test Cases ***
Checking radio buttons
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    Sleep    4

    Wait Until Element Is Visible    xpath://*[@id="yes"]
    Select Radio Button    answer    yes
    Sleep    3
    Select Radio Button    answer    no
    Sleep    3
    Select Radio Button    foobar    foo

    Sleep    3

    Close Browser

*** Keywords ***