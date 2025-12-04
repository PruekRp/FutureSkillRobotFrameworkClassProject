*** Settings ***
Library    SeleniumLibrary
Resource    ../keywords/CommonKeywords.robot
Resource    ../keywords/RegisterPageKeyword.robot
Resource   ../keywords/OtpPageKeyword.robot
Variables    ../resources/testdata/testdata.yaml
Variables    ../resources/config/config.yaml
Suite Setup    Open Browser    ${BASE_URL}    chrome
Suite Teardown    Close Browser

*** Test Cases ***
As a user, I want to register a new account
    When Register New User    ${email}    ${first_name}    ${last_name}    ${phone_number}    ${valid_password}
    Then Verify OTP Page Displayed message as "ระบบได้ส่งรหัส OTP ไปยังเบอร์โทรศัพท์"
    [Teardown]    Close Browser