*** Settings ***
Library     AppiumLibrary
Variables   ../PageObjects/HomePageLocators.py

*** Keywords ***
Handle Popup If Present
    Run Keyword And Ignore Error    Press Keycode    4

Select Dropdown
    Click Element    ${drp_deviceList}

Choose Mobile Gateway
    Click Element    ${txt_mobileGateway}