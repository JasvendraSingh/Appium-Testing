*** Settings ***
Library    AppiumLibrary

*** Variables ***
${remote_url}           http://localhost:4723/wd/hub
${platform_name}        Android
${platform_version}     10
${device_name}          Nokia 6.1 Plus
${udid}                 DRGID19082203620
${app_package}          com.saucelabs.mydemoapp.rn
${app_activity}         com.saucelabs.mydemoapp.rn.MainActivity
${automation_name}      UiAutomator2
${pass}                10203040
${valid_user}                bob@example.com
${password_field}      //android.widget.EditText[@content-desc="Password input field"]
${user_field}          //android.widget.EditText[@content-desc="Username input field"]
${logout}              new UiSelector().text("Log Out")
${button}              new UiSelector().resourceId("android:id/button1")


*** Keywords ***
opens
     ${desired_caps}=    Create Dictionary    appium:platformName=${platform_name}    appium:platformVersion=${platform_version}    appium:deviceName=${device_name}    appium:udid=${udid}    appium:appPackage=${app_package}    appium:appActivity=${app_activity}    appium:automationName=${automation_name}
    Open Application     ${remote_url}        desired_capabilities=${desired_caps}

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
    Input Password                      locator=${password_field}     text=${pass}
    Click Element                       android=new UiSelector().description("Login button")

