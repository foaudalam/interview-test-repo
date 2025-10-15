*** Settings ***
Library    SeleniumLibrary
Library    AppiumLibrary
Suite Setup      Close Application
Suite Teardown  Open Application

*** Variables ***
${REMOTE_URL}       http://127.0.0.1:4723/wd/hub
${PLATFORM_NAME}    Android
${DEVICE_NAME}      emulator-5554
${APP_PACKAGE}      com.example.app
${APP_ACTIVITY}     com.client.InitActivity
${USERNAME}         testuser
${PASSWORD}         123456

*** Keywords ***
Open Application
    Open Application    ${REMOTE_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    automationName=UiAutomator2
    Wait Until Page Contains Element    id=username    timeout=5

Close Application
    Close Application

Perform Login
    Input Text    id=username    ${USERNAME}
    Input Text    id=//*[resource-id='password']    ${PASSWORD}
    
*** Test Cases ***
Test Case 1
    Perform Login
    Wait Until Page Contains Element    id=welcome_message    timeout=5
    Element Text Should Be    id=welcome_message    Welcome, ${USERNAME}
    Logout
