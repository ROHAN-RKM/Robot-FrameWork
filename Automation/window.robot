*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}  https://www.flipkart.com/
${browser}  chrome


*** Test Cases ***
Window/Tab
    Steps


*** Keywords ***
Steps
    Open Browser        ${url}      chrome
    Maximize Browser Window
    Sleep    3
    Click Link    xpath://a[@aria-label='Myntra']
    Sleep    3
    #this will switch tab from one to another
    Switch Window       Online Shopping Site for Mobiles, Electronics, Furniture, Grocery, Lifestyle, Books & More. Best Offers!
    Sleep    3
    #to close current opened/switched window
    Close Window
    Sleep    3
    Close Browser