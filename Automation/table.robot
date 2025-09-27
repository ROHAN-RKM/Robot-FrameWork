*** Settings ***
Library  SeleniumLibrary


*** Variables ***
${url}  https://www.tutorialspoint.com/selenium/practice/webtables.php
${browser}  chrome


*** Test Cases ***
Tables
    Steps

*** Keywords ***
Steps
    Open Browser    ${url}     ${browser}
    Maximize Browser Window
    # Get element count is used to get the no. of count of specied element in that attribute.
    #for ex for gettig column count we fetched till th and we wanted to count how many times th" is repeating in "tr" atrribute which is in thead attribute.
    #writing rows as a variable in front of get element count says that we want to store the value of get element count in that variable.
    ${rows}     Get Element Count    xpath://table[@class='table table-striped mt-3']/tbody/tr
    ${columns}     Get Element Count    xpath://table[@class='table table-striped mt-3']//thead//tr/th

    Log To Console    ${rows}
    Log To Console    ${columns}

