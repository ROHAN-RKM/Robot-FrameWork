*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url1}  https://www.google.co.in\
${url2}  https://www.yahoo.com
${browser}  chrome


*** Test Cases ***
Browser change/Back
    Steps


*** Keywords ***
Steps
    Open Browser        ${url1}      chrome
    Maximize Browser Window
    Sleep    3
    Go To    ${url2}          # This go to will redirect the window to the next page or the url selected/given
    Sleep    3
    Go Back                   # This will redirect to the  previous page(back button)
    Sleep    3

    Close Browser