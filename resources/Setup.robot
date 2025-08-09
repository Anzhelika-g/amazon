*** Settings ***
Library     SeleniumLibrary
Resource    ../variables/env.robot
Resource    resources/Helper.robot
Resource    resources/page_objects/Home_Page.robot

*** Keywords ***
User Opens Browser
    [Documentation]    This keyword is used to open browser
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    ${TIMEOUT}
    Handle Continue Shopping Interruption
    Dismiss Delivery Toast If Present

User Closes Browser
    [Documentation]    This keyword is used to close the currently open browser
    Close Browser
