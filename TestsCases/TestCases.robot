*** Settings ***
Resource    ../Resources/CommonKeywords.robot
Resource    ../Resources/LoginPageKeywords.robot
Resource    ../Resources/HomePageKeywords.robot
Resource    ../Resources/SettingsPageKeywords.robot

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
    Close the Application