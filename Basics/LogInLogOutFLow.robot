*** Settings ***
Library    AppiumLibrary

*** Variables ***
#Without wired connections
${REMOTE_URL}          http://127.0.0.1:4723
${PLATFORM_NAME}       Android
${AUTOMATION_NAME}     UiAutomator2
${DEVICE_NAME}         Android
${UDID}                10BF9K1RXJ001YH
${APP_PACKAGE}         com.legrand.homecontrol
${APP_ACTIVITY}        com.netatmo.legrand.homecontent.MainActivity

#LogInPage
${LOGIN_LINK}     xpath=//android.view.View[@resource-id="sign_in"]/android.widget.Button
${EMAIL_FIELD}    xpath=//android.widget.EditText[@resource-id="com.legrand.homecontrol:id/sign_in_view_email_text"]
${PASS_FIELD}     xpath=//android.widget.EditText[@resource-id="com.legrand.homecontrol:id/sign_in_view_password_text"]
${LOGIN_BTN}      xpath=//android.widget.Button[@text="Log in"]

#HomePage
${DROPDOWN}        xpath=//android.widget.TextView[@text="MPP1210"]
${MOBILE_GATEWAY}   xpath=//android.widget.ScrollView/android.view.View[12]

#SettingPage
${SETTINGS_ICON}    xpath=//androidx.compose.ui.platform.ComposeView/android.view.View/android.view.View/android.view.View[2]/android.view.View/android.view.View[3]/android.view.View[4]
${LOGOUT_OPTION}    Logout
${FINAL_LOGOUT}     xpath=//android.view.ViewGroup/android.view.View/android.view.View/android.view.View/android.view.View[1]/android.widget.Button
${LOGOUT_BTN2}      xpath=//android.widget.TextView[@text="Logout"]

*** Test Cases ***
Open Application In Mobile
    Launch Application
    Open Login Screen
    Enter Email    legrandthaneqa1+1@gmail.com
    Enter Password    Legrandqa@12
    Click Login Button
    Sleep    20s
    # Handle Popup If Present
    # Select Dropdown
    # Choose Mobile Gateway
    Open Settings
    Scroll And Click Logout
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

#Login Page
Open Login Screen
    Click Element    ${LOGIN_LINK}

Enter Email
    [Arguments]    ${email}
    Input Text    ${EMAIL_FIELD}    ${email}

Enter Password
    [Arguments]    ${password}
    Input Text    ${PASS_FIELD}    ${password}

Click Login Button
    Click Element    ${LOGIN_BTN}

#Home Page
Handle Popup If Present
    Run Keyword And Ignore Error    Press Keycode    4
Select Dropdown
    Click Element    ${DROPDOWN}

Choose Mobile Gateway
    Click Element    ${MOBILE_GATEWAY}

#Settings Page
Open Settings
    Click Element    ${SETTINGS_ICON}

Scroll And Click Logout
    Click Element    android=new UiScrollable(new UiSelector().scrollable(true)).scrollTextIntoView("${LOGOUT_OPTION}")
    Click Element    xpath=//android.widget.TextView[@text="Logout"]
