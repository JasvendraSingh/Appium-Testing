*** Settings ***
Library           AppiumLibrary

*** Variables ***
${address_line_1}           221B
${address_line_2}           Baker Street
${name}                     Sherlock Holmes
${AB_button}                xpath=//android.view.ViewGroup[@content-desc="sort button"]/android.widget.ImageView
${sorting_interface}        android=new UiSelector().className("android.view.ViewGroup").instance(3)
${Backpack}                 android=new UiSelector().className("android.widget.ImageView").instance(4)
${Bike_Light}               android=new UiSelector().className("android.widget.ImageView").instance(5)
${Bolt_T-Shirt}             android=new UiSelector().className("android.widget.ImageView").instance(6)
${Fleece_Jacket}            android=new UiSelector().className("android.widget.ImageView").instance(7)
${Onesie}                   android=new UiSelector().className("android.widget.ImageView").instance(8)
${T-Shirt}                  android=new UiSelector().className("android.widget.ImageView").instance(9)
${highlights}               xpath=//android.widget.TextView[@content-desc="product description"]
@{description}              Carry all the things with the sleek, streamlined Sly Pack that melds uncompromising style with unequaled laptop and tablet protection.    A red light isn't the desired state in testing but it sure helps when riding your bike at night. Water-resistant with 3 lighting modes, 1 AAA battery included.    Get your testing superhero on with the Sauce Labs bolt T-shirt. From American Apparel, 100% ringspun combed cotton, heather gray with red bolt.    It's not every day that you come across a midweight quarter-zip fleece jacket capable of handling everything from a relaxing day outdoors to a busy day at the office.    Rib snap infant onesie for the junior automation engineer in development. Reinforced 3-snap bottom closure, two-needle hemmed sleeved and bottom won't unravel.    This classic Sauce Labs t-shirt is perfect to wear when cozying up to your keyboard to automate a few tests. Super-soft and comfy ringspun combed cotton.


    
*** Keywords ***
Products
    Click Element      xpath=//android.view.ViewGroup[@content-desc="open menu"]/android.widget.ImageView
    Wait Until Element Is Visible    android=new UiSelector().text("Catalog")
    Click Element       android=new UiSelector().text("Catalog")
    Wait Until Element Is Visible     ${Backpack}
    Click Element                     ${Backpack}
    Cart Button
    Click Element                     ${Bike_Light}
    Cart button
    Click Element                     ${Bolt_T-Shirt}
    Cart Button
    Click Element                     ${Fleece_Jacket}
    Cart Button
    Click Element                     ${Onesie}
    Cart Button
    Click Element                     ${T-Shirt}
    Cart Button
    
Remove
    Click Element      android=new UiSelector().text("6")
    Wait Until Element Is Visible    android=new UiSelector().text("My Cart")
    Click Element    xpath=(//android.widget.TextView[@text="Remove Item"])[1]

ToCheckout
    Swipe              ${602}    ${1504}    ${618}    ${805}
    Swipe              ${602}    ${1504}    ${618}    ${805}
    Click Element      android=new UiSelector().description("Proceed To Checkout button")

Cart Button
    Wait Until Element Is Visible    locator=xpath=//android.widget.TextView[@text='Add To Cart']
    Click Element                    xpath=//android.widget.TextView[@text='Add To Cart']
    Go Back

Address
    Input Text    xpath=//android.widget.EditText[@content-desc="Full Name* input field"]      ${name}
    Input Text    xpath=//android.widget.EditText[@content-desc="Address Line 1* input field"]    ${address_line_1}
    Input Text    xpath=//android.widget.EditText[@content-desc="Address Line 2 input field"]     ${address_line_2}
    Input Text    xpath=//android.widget.EditText[@content-desc="City* input field"]               text=London
    Input Text    xpath=//android.widget.EditText[@content-desc="State/Region input field"]        text=England
    Input Text    xpath=//android.widget.EditText[@content-desc="Zip Code* input field"]            text=121212
    Input Text    xpath=//android.widget.EditText[@content-desc="Country* input field"]        text=United Kingdom
    Capture Page Screenshot    
    Click Element        android=new UiSelector().description("To Payment button")
    
Payments Details
    Element Should Be Visible     xpath=//android.widget.EditText[@content-desc="Full Name* input field"]
    Input Text    xpath=//android.widget.EditText[@content-desc="Full Name* input field"]    ${name}
    Input Text    xpath=//android.widget.EditText[@content-desc="Card Number* input field"]    text=4212112598681475
    Page Should Not Contain Element    xpath=//android.widget.TextView[@text="Value looks invalid."][0]
    Input Text    xpath=//android.widget.EditText[@content-desc="Expiration Date* input field"]    text=0928
    Page Should Not Contain Element    xpath=(//android.widget.TextView[@text="Value looks invalid."])[1]
    Input Text    xpath=//android.widget.EditText[@content-desc="Security Code* input field"]    text=111
    Page Should Not Contain Element    xpath=(//android.widget.TextView[@text="Value looks invalid."])[2]
    Click Element    xpath=//android.view.ViewGroup[@content-desc="Review Order button"]

Review Page
    Swipe              ${602}    ${1504}    ${618}    ${805}
    Swipe              ${602}    ${1504}    ${618}    ${805}
    Swipe              ${602}    ${1504}    ${618}    ${805}
    Swipe              ${602}    ${1504}    ${618}    ${805}
    Page Should Contain Element    xpath=//android.widget.TextView[@text="Sherlock Holmes"]
    Page Should Contain Element    xpath=//android.widget.TextView[@text="221B, Baker Street"]
    Page Should Contain Element    xpath=//android.widget.TextView[@text="London, England"]
    Page Should Contain Element    xpath=//android.widget.TextView[@text="United Kingdom, 121212"]
    Page Should Contain Element    xpath=//android.widget.TextView[@text="Sherlock Holmes"]
    Page Should Contain Element    xpath=//android.widget.TextView[@text="4212 1125 9868 1475"]
    Page Should Contain Element    xpath=//android.widget.TextView[@text="Exp: 09/28"]
    Click Element                  xpath=//android.view.ViewGroup[@content-desc="Place Order button"]

sort
    Click Element                    ${AB_button}
    Wait Until Element Is Visible    ${sorting_interface}

remark
    Element Should Contain Text       android=new UiSelector().description("Close Modal button")    Close Model

names check
    Element Text Should Be       android=new UiSelector().text("$29.99")                         $29.99
    Element Text Should Be       android=new UiSelector().text("Sauce Labs Backpack")            Sauce Labs Backpack
    Element Text Should Be       android=new UiSelector().text("$9.99")                          $9.99
    Element Text Should Be       android=new UiSelector().text("Sauce Labs Bike Light")          Sauce Labs Bike Light
    Element Text Should Be       android=new UiSelector().text("$15.99")                         $15.99
    Element Text Should Be       android=new UiSelector().text("Sauce Labs Bolt T-Shirt")        Sauce Labs Bolt T-Shirt
    Element Text Should Be       android=new UiSelector().text("$49.99")                         $49.99
    Element Text Should Be       android=new UiSelector().text("Sauce Labs Fleece Jacket")       Sauce Labs Fleece Jacket
    Swipe                        ${602}    ${1504}    ${602}    ${805}
    Swipe                        ${602}    ${1504}    ${602}    ${805}
    Element Text Should Be       android=new UiSelector().text("$7.99")                          $7.99
    Element Text Should Be       android=new UiSelector().text("Sauce Labs Onesie")              Sauce Labs Onesie
    Element Text Should Be       android=new UiSelector().text("$15.99").instance(1)             $15.99
    Element Text Should Be       android=new UiSelector().text("Test.allTheThings() T-Shirt")    Sauce Labs T-Shirt

items interact
    Click Element              android=new UiSelector().className("android.widget.ImageView").instance(5)
    Click Element              android=new UiSelector().className("android.widget.ImageView").instance(5)
    Click Element              android=new UiSelector().className("android.widget.ImageView").instance(4)
