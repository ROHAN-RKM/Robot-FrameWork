*** Settings ***
Library  SeleniumLibrary


*** Variables ***
${url}  https://www.flipkart.com
${browser}  chrome


*** Test Cases ***
Screenshot
    insidegoogle

*** Keywords ***
insidegoogle
    Open Browser    ${url}     ${browser}
    Maximize Browser Window

    Capture Element Screenshot    xpath://a[@class='_3n8fna1co _3n8fna10j _3n8fnaod _3n8fna1 _3n8fnac7 _1i2djtb9 _9nihix1c']//img[@alt='Image']     phone.png
    Capture Page Screenshot     flipkart.png

    Sleep    3
    Close Browser