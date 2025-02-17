*** Settings ***
Resource           Login-logout Steps.robot
Suite Setup        opens
Suite Teardown     tears

*** Variables ***
${text}        

*** Test Cases ***
Login/Logout    Default    UserData
    [Template]    Logsystem
