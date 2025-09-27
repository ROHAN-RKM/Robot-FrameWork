*** Settings ***
Library  SeleniumLibrary


*** Variables ***
${url}  https://www.tutorialspoint.com/selenium/practice/webtables.php
${browser}  chrome


*** Test Cases ***
TableValdation
    Steps

*** Keywords ***
Steps
    Open Browser    ${url}     ${browser}
    Maximize Browser Window
    # Here we are verifying the table rows and columns through these commands
    #we give xpath of the table label... and column/row and the value we want to fetch in that particular row/column
    Table Column Should Contain    xpath://table[@class='table table-striped mt-3']    1    First Name
    Table Row Should Contain    xpath://table[@class='table table-striped mt-3']    4    2000
    
    # table cell should contain scans the table with specific cell details given by rows and colums which is specified here and the value.
    Table Cell Should Contain    xpath://table[@class='table table-striped mt-3']    4    5    2000
    # Table header should contain scans the header of the table and validated if the value given is found in that header or not
    Table Header Should Contain    xpath://table[@class='table table-striped mt-3']    Email

    Close Browser


