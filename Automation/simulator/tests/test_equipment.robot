*** Settings ***
Documentation    Equipment API Automation Tests
Resource         resources/equipment_keywords.resource
Suite Setup      Create Equipment API Session

*** Test Cases ***
Test Get All Equipment
    Log To Console    Test1 Started

    ${response}=    Get All Equipment
    ${data}=    Set Variable    ${response.json()}

    Should Be Equal As Integers    ${response.status_code}    200

    Should Be True    isinstance($data, list)

    Length Should Be    ${data}    3

    Should Be Equal As Integers    ${data}[0][id]    101
    Should Be Equal    ${data}[0][name]    Flight Control Unit
    Should Be Equal    ${data}[0][type]    FCU
    Should Be Equal    ${data}[0][status]    Operational


Test Get Equipment By ID 101
    Log To Console    Test2 Started

    ${response}=    Get Equipment By ID    101
    ${data}=    Set Variable    ${response.json()}

    Should Be Equal As Integers    ${response.status_code}    200

    Should Be True    isinstance($data, dict)

    Should Be Equal As Integers    ${data}[id]    101
    Should Be Equal    ${data}[name]    Flight Control Unit
    Should Be Equal    ${data}[type]    FCU
    Should Be Equal    ${data}[status]    Operational
