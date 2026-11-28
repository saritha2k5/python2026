
*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    http://127.0.0.1:5001

*** Test Cases ***
Test Get All Equipment
    Log To Console    Test1 Started

    ${response}=    GET    ${BASE_URL}/api/equipment
    ...    expected_status=200

    # Assert HTTP status code
    Should Be Equal As Integers    ${response.status_code}    200

    # Get JSON response
    ${data}=    Set Variable    ${response.json()}

    # Assert response is a list
    Should Be True    isinstance($data, list)

    # Assert response contains exactly 3 records
    Length Should Be    ${data}    3

    # Assert response is not empty
    Should Not Be Empty    ${data}

    # Assert response contains equipment data
    Should Contain    ${data}[0]    id
    Should Contain    ${data}[0]    name


Test Get Equipment By ID 101
    Log To Console    Test2 Started

    ${response}=    GET    ${BASE_URL}/api/equipment/101
    ...    expected_status=200

    # Assert HTTP status code
    Should Be Equal As Integers    ${response.status_code}    200

    # Get JSON response
    ${data}=    Set Variable    ${response.json()}

    # Assert response is a dictionary
    Should Be True    isinstance($data, dict)

    # Assert equipment ID is 101
    Should Be Equal As Integers    ${data}[id]    101

    # Assert equipment name exists
    Should Not Be Empty    ${data}[name]
