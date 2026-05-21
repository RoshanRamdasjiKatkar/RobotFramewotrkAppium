*** Settings ***
Library     AppiumLibrary
Variables   ../PageObjects/SettingsPageLocators.py

*** Keywords ***
Open Settings
    Click Element    ${icon_settings}

Scroll And Click Logout
    Click Element
    ...    android=new UiScrollable(new UiSelector().scrollable(true)).scrollTextIntoView("${txt_logout}")
    Click Element    ${btn_logout}