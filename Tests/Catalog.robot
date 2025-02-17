*** Settings ***
Resource          Base.resource
Resource          Catalog Steps.robot
Suite Setup        opens
Suite Teardown     tears


*** Test Cases ***
Products & Cart Page Test
    Products & Cart Page Steps
    Element Should Be Visible           android=new UiSelector().text("Login").instance(0)

Checkout Page Test
    Checkout Page Steps
    [Tags]    Catalog
    Page Should Contain Element      xpath=//android.widget.TextView[@text="Thank you for your order"]
    Checkout Page Log To Console Steps

Sorting Option Test
    Sorting Option Steps

Rating Test
    Rating Steps

Items Test
    Items Page Steps