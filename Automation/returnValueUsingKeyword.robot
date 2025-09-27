*** Settings ***
Library  SeleniumLibrary


*** Variables ***
${url}  https://artoftesting.com/samplesiteforselenium
${url2}  https://www.google.com
${browser}  chrome


*** Test Cases ***
Keywords
    ${pagetitle}     launchingBrowser        ${url}      ${browser}    #---->Passing as a parameter
    Log To Console    ${pagetitle}
    Log    ${pagetitle}
    Scrolling
    DragnDrop

*** Keywords ***
launchingBrowser
    [Arguments]     ${weburl}   ${webbrowser}   #---->  Receiving the paramters as arguements
    Open Browser    ${weburl}     ${webbrowser}  #----> Using the value of the paramters
    Maximize Browser Window
    ${gettitle}     Get Title     #----> Get Title is used to get the title of the tab opened
    [Return]        ${gettitle}   #----> Return is used to return the title/anything.
Scrolling
    Execute Javascript  window.scrollTo(0,document.body.scrollHeight)
    Sleep    3
DragnDrop             # xpath for which image      #xpath for target location
    Drag And Drop    xpath://img[@id='myImage']    xpath://div[@id='targetDiv']
    Sleep    3
    Close Browser