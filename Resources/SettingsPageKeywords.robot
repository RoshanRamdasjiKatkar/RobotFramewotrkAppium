*** Settings ***
Library     AppiumLibrary
Variables   ../PageObjects/SettingsPageLocators.py

*** Keywords ***
Open Settings
    Wait Until Element Is Visible    ${icon_settings}    timeout=15s
    Click Element    ${icon_settings}

Scroll And Click Logout
    FOR    ${i}    IN RANGE    5
        ${is_visible}=    Run Keyword And Return Status
        ...    Element Should Be Visible    ${btn_logout}
        Exit For Loop If    ${is_visible}
        Swipe By Percent    50    80    50    30    500
    END
    Wait Until Element Is Visible    ${btn_logout}    timeout=5s
    Click Element    ${btn_logout}