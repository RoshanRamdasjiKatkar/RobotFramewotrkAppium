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

    
Extarct and Comapre the text with actual
    ${actual_text}=    Get Text    ${wrong_email_password_popup}
    Log To Console    Actual Popup Text: ${actual_text}

    ${expected_text}=    Set Variable    Wrong email or password
    Should Be Equal    ${actual_text}    ${expected_text}