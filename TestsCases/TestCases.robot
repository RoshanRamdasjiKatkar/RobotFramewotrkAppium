*** Settings ***
Resource    ../Resources/CommonKeywords.robot
Resource    ../Resources/LoginPageKeywords.robot
Resource    ../Resources/HomePageKeywords.robot
Resource    ../Resources/SettingsPageKeywords.robot

*** Test Cases ***
# Open Application In Mobile
#     Launch Application
#     Open Login Screen
#     Enter Email    legrandthaneqa1+1@gmail.com
#     Enter Password    Legrandqa@12
#     Click Login Button
#     Sleep    15s
#     Handle Popup If Present
#     # Select Dropdown
#     # Choose Mobile Gateway
#     Open Settings
#     Scroll And Click Logout
#     Sleep    5s
#     Capture Page Screenshot
#     Close the Application

# Login with valid email and empty password
#     Launch Application
#     Open Login Screen
#     Enter Email    legrandthaneqa1+1@gmail.com
#     Sleep    5s
#     Click Login Button
#     Capture Page Screenshot
#     Close the Application

# Login with valid password and empty email
#     Launch Application
#     Open Login Screen
#     Enter Password    Legrandqa@12
#     Click Login Button
#     Sleep    5s
#     Capture Page Screenshot
#     Close the Application
    
Log with wrong password and email
    Launch Application
    Open Login Screen
    Enter Email    legrandthaneqa@gm7ail.com
    Enter Password    Legrandqa@12
    Click Login Button
    Wait Until Element Is Visible    ${wrong_email_password_popup}    10s
    Extarct and Comapre the text with actual
    Capture Page Screenshot
    Close the Application
    
