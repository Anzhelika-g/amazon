*** Settings ***
Documentation    This resource file contains keywords specific to the Home page

Resource    resources/Helper.robot

*** Variables ***
${HOME_PAGE_HEADER_NAV_LINKS}    //a[text()="_VALUE_"]
${HOME_PAGE_DISMISS_TOAST_BUTTON}    //input[@data-action-type="DISMISS"]

*** Keywords ***
Click On Navigation Link
    [Arguments]    ${option}
    [Documentation]    This keyword is used to click on a top header navigation link based on the link name
    ${locator}=    Helper.Construct Locator    ${HOME_PAGE_HEADER_NAV_LINKS}    ${option}
    Wait Until Element Is Visible    ${locator}
    Click Element    ${locator}     

Click On The Top Menu Link And Navigate To The Selected Page
    [Arguments]    ${option}
    [Documentation]    This keyword is used to click on top navigation link and verifies navigation occurred by checking
     ...                page title
    Click On Navigation Link    ${option}
    Helper.Title Should Contain    ${option}
    
Dismiss Delivery Toast If Present
    [Documentation]    Dismisses the delivery location popup toast if it appears
    ${toast_visible}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${HOME_PAGE_DISMISS_TOAST_BUTTON}    timeout=5s
    Run Keyword If    ${toast_visible}    Click Element    ${HOME_PAGE_DISMISS_TOAST_BUTTON}
