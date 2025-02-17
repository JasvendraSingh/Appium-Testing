*** Settings ***
Resource         Base.resource
Resource         Fingerprint Steps.robot
Test Setup       Opens
Test Teardown    Tears

*** Test Cases ***
Fingerprint Authentication Test
      Finger
      Wait Until Page Contains Element         xpath=//android.widget.TextView[@text="Products"]
