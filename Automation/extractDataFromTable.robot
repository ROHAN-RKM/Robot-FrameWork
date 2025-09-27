*** Settings ***
Library  SeleniumLibrary


*** Variables ***
${url}  https://www.tutorialspoint.com/selenium/practice/webtables.php
${browser}  chrome


*** Test Cases ***
TablesDataExtract
    Steps

*** Keywords ***
Steps
    Open Browser    ${url}     ${browser}
    Maximize Browser Window
    # Get Text is used to extract the data or what is written in that specific row and column by providing the exact location.
    ${data}     Get Text    xpath://table[@class='table table-striped mt-3']/tbody/tr[1]/td[1]
    Log To Console    ${data}

    ${data2}     Get Text    xpath://table[@class='table table-striped mt-3']/tbody/tr[3]/td[4]
    Log To Console    ${data2}

