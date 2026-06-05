*** Settings ***
Resource          ../resources/keywords.robot
Test Teardown     Close Test Browser

*** Test Cases ***
TC001 - Login Success
    Open Browser To Login Page
    Input Login Credentials    ${credentials.valid.username}    ${credentials.valid.password}
    Click Login Button
    Verify Login Success
    Logout From Application

TC002 - Login Failed - Password Incorrect
    Open Browser To Login Page
    Input Login Credentials    ${credentials.wrong_password.username}    ${credentials.wrong_password.password}
    Click Login Button
    Verify Error Message       ${messages.wrong}

TC003 - Login Failed - Username Not Found
    Open Browser To Login Page
    Input Login Credentials    ${credentials.invalid.username}    ${credentials.invalid.password}
    Click Login Button
    Verify Error Message       ${messages.wrong}

TC004 - Login Failed - Locked Out User
    Open Browser To Login Page
    Input Login Credentials    ${credentials.locked.username}    ${credentials.locked.password}
    Click Login Button
    Verify Error Message       ${messages.locked}

TC005 - Login Failed - Empty Credentials
    Open Browser To Login Page
    Click Login Button
    Verify Error Message       ${messages.empty}