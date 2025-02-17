*** Settings ***
Library           AppiumLibrary
Library           DataDriver        users.csv
Resource          Base.resource

*** Variables ***
${text}

*** Keywords ***
Logout
    Click Element                       xpath=//android.view.ViewGroup[@content-desc="open menu"]/android.widget.ImageView
    Wait Until Page Contains Element    android=${logout}
    Click Element                       android=${logout}
    Click Element                       android=${button}
    Click Element                       android=${button}
    Clear Text                          locator=//android.widget.EditText[@content-desc="Username input field"]
    Clear Text                          locator=//android.widget.EditText[@content-desc="Password input field"]

Logsystem
    [Arguments]    ${users}
    Click Element                       android=new UiSelector().className("android.widget.ImageView").instance(0)
    Wait Until Element Is Visible       xpath=//android.widget.TextView[@text="Log In"]
    Click Element                       xpath=//android.widget.TextView[@text="Log In"]
    Login                               ${users}    ${pass}
    Page Should Not Contain Element     xpath=//android.widget.TextView[@text="Sorry, this user has been locked out."]
    Logout
