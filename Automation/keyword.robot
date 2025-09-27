*** Settings ***
Library  SeleniumLibrary


*** Variables ***
${url}  https://artoftesting.com/samplesiteforselenium
${browser}  chrome


*** Test Cases ***
Keywords
    launchingBrowser        ${url}      ${browser}    #---->Passing as a parameter
    Scrolling
    DragnDrop

*** Keywords ***
launchingBrowser
    [Arguments]     ${weburl}   ${webbrowser}   #----> Receiving the paramters as arguements
    Open Browser    ${weburl}     ${webbrowser}  #----> Using the value of the paramters
    Maximize Browser Window
Scrolling
    Execute Javascript  window.scrollTo(0,document.body.scrollHeight)
    Sleep    3
DragnDrop             # xpath for which image      #xpath for target location
    Drag And Drop    xpath://img[@id='myImage']    xpath://div[@id='targetDiv']
    Sleep    3
    Close Browser