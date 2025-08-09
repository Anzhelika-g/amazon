*** Settings ***
Documentation    This resource file contains helper keywords

Library    SeleniumLibrary
Library    BuiltIn
Library    String

*** Variables ***
${HELPER_WAITING_TIMEOUT}    15s

${HELPER_REPLACABLE_VALUE}    _VALUE_
${CONTINUE_SHOPPING_BUTTON}    //button[@type="submit" and text()="Continue shopping"]


*** Keywords ***
Handle Continue Shopping Interruption
    [Documentation]    Handles the Amazon anti-bot screen by clicking 'Continue shopping' if it appears
    ${is_present}=    Run Keyword And Return Status    Element Should Be Visible    ${CONTINUE_SHOPPING_BUTTON}    timeout=5s
    Run Keyword If    ${is_present}    Click Element    ${CONTINUE_SHOPPING_BUTTON}
    Run Keyword If    ${is_present}    Wait Until Page Contains Element    //a[@aria-label="Amazon"]    timeout=10s

Construct Locator
    [Arguments]    ${replacable_locator}    ${replacing_value}
    [Documentation]    This keyword is used to construct a locator string by replacing placeholder with actual value
    
    ${locator}=    Replace String    ${replacable_locator}    ${HELPER_REPLACABLE_VALUE}    ${replacing_value}
    [Return]    ${locator}

Title Should Contain
    [Arguments]    ${expected}
    [Documentation]    This keyword is used to verify that the current page title contains the expected string.
    ${title}=    Get Title
    Should Contain    ${title}    ${expected}

