*** Settings ***
Documentation    TC0001 Verify by clicking "Sell" top category system navigates to the "Sell" page
Resource          ../resources/Setup.robot
Resource          resources/page_objects/Home_Page.robot

Suite Setup       User Opens Browser
Suite Teardown    User Closes Browser

*** Test Cases ***
Test Case 1 TC0001 Verify by clicking "Sell" top category system navigates to the "Sell" page
    [Tags]    regression_test
    Given User opens Amazon page
    Then User clicks on "Today's Deals" in the top menu and verifies the selected page is navigated
    And User clicks on "Registry" in the top menu and verifies the selected page is navigated
    Then User clicks on "Prime Video" in the top menu and verifies the selected page is navigated
    And User clicks on "Gift Cards" in the top menu and verifies the selected page is navigated
    Then User clicks on "Customer Service" in the top menu and verifies the selected page is navigated
    And User clicks on "Sell" in the top menu and verifies the selected page is navigated

*** Keywords ***
User opens Amazon page
    [Documentation]    This keyword is used to verify the Amazon homepage has loaded by checking the page title.
    Helper.Title Should Contain    Amazon.com

User clicks on "Today's Deals" in the top menu and verifies the selected page is navigated
    [Documentation]    This keyword is used to click on the "Today's Deals" link from the home page
    Click On The Top Menu Link And Navigate To The Selected Page    Today's Deals

User clicks on "Registry" in the top menu and verifies the selected page is navigated
    [Documentation]    This keyword is used to click on the "Registry" link from the home page
    Click On The Top Menu Link And Navigate To The Selected Page    Registry

User clicks on "Prime Video" in the top menu and verifies the selected page is navigated
    [Documentation]    This keyword is used to click on the "Prime Video" link from the home page
    Click On The Top Menu Link And Navigate To The Selected Page    Prime Video

User clicks on "Gift Cards" in the top menu and verifies the selected page is navigated
    [Documentation]    This keyword is used to click on the "Gift Cards" link from the home page
    Click On The Top Menu Link And Navigate To The Selected Page    Gift Cards

User clicks on "Customer Service" in the top menu and verifies the selected page is navigated
    [Documentation]    This keyword is used to click on the "Customer Service" link from the home page
    Click On The Top Menu Link And Navigate To The Selected Page    Customer Service

User clicks on "Sell" in the top menu and verifies the selected page is navigated
    [Documentation]    This keyword is used to click on the "Sell" link from the home page
    Click On The Top Menu Link And Navigate To The Selected Page    Sell