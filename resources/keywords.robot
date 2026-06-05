*** Settings ***
Library           SeleniumLibrary
Resource          variables.robot

*** Keywords ***
Open Browser To Login Page
    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    ${prefs}=    Create Dictionary
    ...    credentials_enable_service=${False}
    ...    profile.password_manager_enabled=${False}
    ...    profile.password_manager_leak_detection=${False}
    ...    safebrowsing.enabled=${True}
    Call Method    ${chrome_options}    add_experimental_option    prefs    ${prefs}
    Call Method    ${chrome_options}    add_argument    --disable-infobars
    Open Browser    url=${environment.base_url}    browser=${environment.browser}    options=${chrome_options}
    Maximize Browser Window
    Title Should Be    Swag Labs

Input Login Credentials
    [Arguments]       ${username}    ${password}
    Input Text        ${LOGIN_USERNAME_FIELD}    ${username}
    Input Text        ${LOGIN_PASSWORD_FIELD}    ${password}

Click Login Button
    Click Button      ${LOGIN_BUTTON}

Verify Login Success
    Location Should Be        ${environment.inventory_url}
    Element Text Should Be    ${PAGE_TITLE}    ${messages.title}

Verify Error Message
    [Arguments]       ${expected_message}
    Element Should Be Visible    ${ERROR_MESSAGE}
    Element Text Should Be       ${ERROR_MESSAGE}    ${expected_message}

Logout From Application
    Wait Until Element Is Visible      ${MENU_BUTTON}
    Click Element                      ${MENU_BUTTON}
    Wait Until Element Is Visible      ${LOGOUT_LINK}
    Click Element                      ${LOGOUT_LINK}
    Wait Until Location Is             ${environment.base_url}

Close Test Browser
    Close Browser