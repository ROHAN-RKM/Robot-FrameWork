*** Settings ***
Library  SeleniumLibrary


*** Variables ***
${url}  https://en.wikipedia.org/wiki/India
${browser}  chrome


*** Test Cases ***
ScrollPage
    insidegoogle

*** Keywords ***
insidegoogle
    Open Browser    ${url}     ${browser}
    Maximize Browser Window
    Sleep    3
    # To scroll the page in robot we have to execute javascript
    # After executing javascript we havr to run the function window.scrollTo(horizontal scrollvalue,vertical scrollvalue)
    Execute Javascript  window.scrollTo(0,2000)
#     Execute Javascript    document.querySelector('body').scrollTop = 1500   ---? another way
    Execute Javascript  window.scrollTo(0,document.body.scrollHeight)  #---> It will scroll the window to the footer of the page.
#    Scroll Element Into View    xpath://figure[1]//figcaption[1]   #---> To scroll the page till the element specified is displayed.
    Sleep    3
    Execute Javascript  window.scrollTo(0,-document.body.scrollHeight) #---> It will do vice versa of it's command as (-) is used
    Sleep    2
    Close Browser