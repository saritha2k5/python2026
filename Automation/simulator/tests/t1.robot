
*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    http://127.0.0.1:5001

*** Test Cases ***
Test Get All Equipment
    Log To Console    Test1 Started

    GET    ${BASE_URL}/api/equipment    expected_status=200

Test Get Equipment By ID 101
    Log To Console    Test2 Started

    GET    ${BASE_URL}/api/equipment/101    expected_status=200
