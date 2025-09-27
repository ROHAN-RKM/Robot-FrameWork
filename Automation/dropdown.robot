*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}      https://www.webdriveruniversity.com/Dropdown-Checkboxes-RadioButtons/index.html
${browser}      chrome

*** Test Cases ***
Checking dropdown box
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    Sleep    3
    Select From List By Index    id:dropdowm-menu-1     2
    Sleep    3
    Select From List By Value    id:dropdowm-menu-2     testng
    Sleep    3
    Select From List By Label    id:dropdowm-menu-3     JQuery
    Sleep    3
    Close Browser

*** Keywords ***