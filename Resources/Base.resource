*** Settings ***
Library    AppiumLibrary
Library    JSONLibrary

*** Variables ***
${remote_url}           http://localhost:xxxx/  #put your own url here
${pass}                 10203040
${valid_user}           bob@example.com
${password_field}       //android.widget.EditText[@content-desc="Password input field"]
${user_field}           //android.widget.EditText[@content-desc="Username input field"]
${logout}               new UiSelector().text("Log Out")
${button}               new UiSelector().resourceId("android:id/button1")

*** Keywords ***
opens
    ${desired_caps}=    Load JSON From File    desired_capabilities.json
    Open Application    ${remote_url}    desired_capabilities=${desired_caps}

tears
    Wait Until Element Is Visible     android=new UiSelector().className("android.widget.ImageView").instance(0)
    Click Element                     android=new UiSelector().className("android.widget.ImageView").instance(0)
    Wait Until Element Is Visible     xpath=//android.widget.TextView[@text="Reset App State"]   
    Click Element                     xpath=//android.widget.TextView[@text="Reset App State"]
    Wait Until Element Is Visible     android=new UiSelector().resourceId("android:id/button1")
    Click Element                     android=new UiSelector().resourceId("android:id/button1")
    Wait Until Element Is Visible     xpath=//android.widget.Button[@resource-id="android:id/button1"]
    Click Element                     xpath=//android.widget.Button[@resource-id="android:id/button1"]
    Click Element                     xpath=//android.widget.TextView[@text="Catalog"]

Login
    [Arguments]    ${user}    ${pass}
    Wait Until Page Contains Element    locator=${user_field}
    Clear Text                          ${user_field}
    Clear Text                          ${password_field}
    Input Text                          locator=${user_field}     text=${user}
    Input Text                      locator=${password_field} text=${pass}
    Click Element                       android=new UiSelector().description("Login button")
