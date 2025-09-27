*** Settings ***
Library  SeleniumLibrary


*** Variables ***
${url}  https://artoftesting.com/samplesiteforselenium
${browser}  chrome


*** Test Cases ***
DragnDrop
    Steps

*** Keywords ***
Steps
    Open Browser    ${url}     ${browser}
    Maximize Browser Window
    Execute Javascript  window.scrollTo(0,document.body.scrollHeight)
    Sleep    3        # xpath for which image      #xpath for target location
    Drag And Drop    xpath://img[@id='myImage']    xpath://div[@id='targetDiv']
    Sleep    3
    Close Browser