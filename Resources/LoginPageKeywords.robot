*** Settings ***
Library     AppiumLibrary
Variables   ../PageObjects/LoginPageLocators.py

*** Keywords ***
Open Login Screen
    Click Element    ${lnk_signIn}

Enter Email
    [Arguments]    ${email}
    Input Text    ${txt_loginUserName}    ${email}

Enter Password
    [Arguments]    ${password}
    Input Text    ${txt_loginPassword}    ${password}

Click Login Button
    Click Element    ${btn_signIn}