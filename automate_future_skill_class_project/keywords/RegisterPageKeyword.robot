*** Settings ***
Library    SeleniumLibrary
Resource   CommonKeywords.robot

*** Keywords ***
Register New User
    [Arguments]    ${email}    ${first_name}    ${last_name}    ${phone_number}    ${password}
    CommonKeywords.Wait until element is ready then click element    xpath=//button[text()="สมัครสมาชิก"]
    CommonKeywords.Wait until element is ready then input text    name=email    ${email}
    CommonKeywords.Wait until element is ready then input text    name=firstName    ${first_name}
    CommonKeywords.Wait until element is ready then input text    name=lastName    ${last_name}
    CommonKeywords.Wait until element is ready then input text    name=phoneNumber    ${phone_number}
    CommonKeywords.Wait until element is ready then input text    name=newPassword    ${password}
    CommonKeywords.Wait until element is ready then input text    name=confirmPassword    ${password}
    CommonKeywords.Wait until element is ready then click element    name=consent
    CommonKeywords.Wait until element is ready then click element    xpath=//button[text()="สมัครสมาชิก"]
