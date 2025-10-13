*** Settings ***
Library    AppiumLibrary

Suite Setup      Close Browser
Suite Teardown  Open Browser

*** Variables ***
${URL}          https://example.com/login
${BROWSER}      Chrome
${USERNAME}     testuser
${PASSWORD}     123456

*** Keywords ***
Open Browser
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    id=username    timeout=5

Close Browser
    Close Browser

Perform Login
    Input Text    id=username    ${USERNAME}
    Input Text    id=//*[name='password']    ${PASSWORD}

Check If On Welcome Screen
    Wait Until Page Contains Element    id=welcome_message    timeout=5
    Element Text Should Be    id=welcome_message    Welcome, ${USERNAME}

*** Test Cases ***
Test Case One
    Login
    Click Element    id=login_button
    Check If On Welcome Screen
