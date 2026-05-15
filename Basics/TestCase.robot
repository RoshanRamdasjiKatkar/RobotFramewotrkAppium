*** Settings ***
Library    AppiumLibrary

*** Variables ***
#With Remote connection
# ${REMOTE_URL}          http://127.0.0.1:4723
# ${PLATFORM_NAME}       Android
# ${AUTOMATION_NAME}     UiAutomator2
# ${DEVICE_NAME}         Android
# ${UDID}                192.168.0.103:5555

# ${APP_PACKAGE}         com.legrand.homecontrol
# ${APP_ACTIVITY}        com.netatmo.legrand.homecontent.MainActivity

#Without wired connections

${REMOTE_URL}          http://127.0.0.1:4723
${PLATFORM_NAME}       Android
${AUTOMATION_NAME}     UiAutomator2
${DEVICE_NAME}         Android
${UDID}                ZA2232VDBR

${APP_PACKAGE}         com.legrand.homecontrol
${APP_ACTIVITY}        com.netatmo.legrand.homecontent.MainActivity

*** Test Cases ***
Open Application In Mobile
    Launch Application
    Sleep    5s
    Capture Page Screenshot
    Close All Applications

*** Keywords ***
Launch Application
    Open Application    ${REMOTE_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    automationName=${AUTOMATION_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    udid=${UDID}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}