*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url1}  https://www.google.com/
${url2}  https://www.flipkart.com/
${url3}  https://www.amazon.in/
${browser}  chrome


*** Test Cases ***
CloseBrowser
    Steps


*** Keywords ***
Steps
    Open Browser        ${url1}     chrome
    Maximize Browser Window
    Sleep    3

    Open Browser        ${url2}     chrome
    Maximize Browser Window
    Sleep    3

    Open Browser        ${url3}     chrome
    Maximize Browser Window
    Sleep    3
    Close All Browsers     #will close all the browsers in one go
#    Close Browser         #will close the browsers one by one