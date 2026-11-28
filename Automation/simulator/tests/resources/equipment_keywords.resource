*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}       http://127.0.0.1:5001
${EQUIPMENT_ID}   101

*** Keywords ***
Create Equipment API Session
    Create Session    equipment_api    ${BASE_URL}

Get All Equipment
    ${response}=    GET On Session
    ...    equipment_api
    ...    /api/equipment
    ...    expected_status=200
    RETURN    ${response}

Get Equipment By ID
    [Arguments]    ${equipment_id}
    ${response}=    GET On Session
    ...    equipment_api
    ...    /api/equipment/${equipment_id}
    ...    expected_status=200
    RETURN    ${response}
