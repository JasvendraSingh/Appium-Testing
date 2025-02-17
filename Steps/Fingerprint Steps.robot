*** Settings ***
Library          AppiumLibrary

*** Variables ***
${burger_menu}        //android.view.ViewGroup[@content-desc="open menu"]/android.widget.ImageView


*** Keywords ***
finger
    Click Element                            ${burger_menu}
    Click Element                            android=new UiSelector().text("FingerPrint")
    Wait Until Page Contains Element         xpath=//android.widget.TextView[@text="FingerPrint"]
    Click Element                            xpath=//android.widget.Switch[@content-desc="biometrics switch"]
    Click Element                            ${burger_menu}
    Wait Until Element Is Visible            xpath=//android.widget.TextView[@text="Log In"]
    Click Element                            xpath=//android.widget.TextView[@text="Log In"]
    Set Sleep Between Wait Loop                    3
