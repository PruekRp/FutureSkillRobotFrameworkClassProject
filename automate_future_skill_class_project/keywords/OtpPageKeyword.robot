*** Settings ***
Library    SeleniumLibrary
Resource   CommonKeywords.robot

*** Keywords ***
Verify OTP Page Displayed message as "${expected_message}"
    CommonKeywords.Wait until page contains element then verify text    ${expected_message}