*** Settings ***
Resource          Catalog Resources.resource
Resource          Base.resource


*** Keywords ***
Products & Cart Page Steps
    Products
    Element Should Contain Text         android=new UiSelector().text("6")              6
    Remove
    Wait Until Element Is Visible       xpath=//android.widget.TextView[@text="5"]
    Element Should Contain Text         xpath=//android.widget.TextView[@text="5"]      5
    ToCheckout
    Wait Until Element Is Visible       android=new UiSelector().text("Login").instance(0)

Checkout Page Steps
    Login    ${valid_user}    ${pass}
    Wait Until Element Is Visible    xpath=//android.widget.TextView[@text="Enter a shipping address"]
    Address
    Wait Until Element Is Visible    xpath=//android.widget.TextView[@text="Enter a payment method"]
    Payments Details
    Wait Until Element Is Visible    xpath=//android.widget.TextView[@text="Review your order"]
    Review Page
    Wait Until Element Is Visible    xpath=//android.view.ViewGroup[@content-desc="Continue Shopping button"]

Checkout Page Log to Console Steps
    Click Element                    xpath=//android.view.ViewGroup[@content-desc="Continue Shopping button"]
    Wait Until Element Is Visible    xpath=//android.widget.TextView[@text="Products"]
    Log To Console                  'Test Clear!'

Sorting Option Steps
    Sort
    Click Element                    android=new UiSelector().description("nameDesc")
    Swipe                            ${602}    ${1504}    ${618}    ${805}
    Sort
    Click Element                    android=new UiSelector().description("priceAsc")
    Sort
    Click Element                    android=new UiSelector().description("priceDesc")
    Swipe                            ${602}    ${1504}    ${618}    ${805}
    Sort
    Click Element                    android=new UiSelector().description("nameAsc")

Rating Steps
    Click Element                         android=new UiSelector().text("󰓏").instance(3)
    Wait Until Element Is Visible         android=new UiSelector().className("android.view.ViewGroup").instance(3)
    Run Keyword And Continue On Failure    Remark
    Click Element                         android=new UiSelector().description("Close Modal button")
    Log To Console                        the text of this button is wrong.

Items Page Steps
    Run Keyword And Continue On Failure    Names Check
    Swipe                        ${602}    ${805}     ${602}    ${1504}
    Swipe                        ${602}    ${805}     ${602}    ${1504}
    Click Element                          ${Backpack}
    Items Interact
    Run Keyword And Continue On Failure    Element Text Should Be    ${highlights}        ${description}[0]
    Go Back
    Click Element                          ${Bike_Light}
    Items Interact
    Run Keyword And Continue On Failure    Element Text Should Be    ${highlights}        ${description}[1]
    Go Back
    Click Element                          ${Bolt_T-Shirt}
    Items Interact
    Run Keyword And Continue On Failure    Element Text Should Be    ${highlights}        ${description}[2]
    Go Back
    Click Element                          ${Fleece_Jacket}
    Items Interact
    Run Keyword And Continue On Failure    Element Text Should Be    ${highlights}        ${description}[3]
    Go Back
    Click Element                          ${Onesie}
    Items Interact
    Run Keyword And Continue On Failure    Element Text Should Be    ${highlights}        ${description}[4]
    Go Back
    Click Element                          ${T-Shirt}
    Items Interact
    Run Keyword And Continue On Failure    Element Text Should Be    ${highlights}        ${description}[5]
    Go Back
