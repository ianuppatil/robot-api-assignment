*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://dummyjson.com

*** Test Cases ***

Test 1 - Get All Products - 200 OK
    ${response}=    GET    ${BASE_URL}/products    expected_status=200
    Should Be Equal As Integers    ${response.status_code}    200


Test 2 - Get Single Product - 200 OK
    ${response}=    GET    ${BASE_URL}/products/1    expected_status=200
    Should Be Equal As Integers    ${response.status_code}    200
    Should Contain    ${response.text}    title


Test 3 - Invalid Product - 404 Not Found
    ${response}=    GET    ${BASE_URL}/products/99999    expected_status=404
    Should Be Equal As Integers    ${response.status_code}    404


Test 4 - Login With Valid User - 200 OK
    ${body}=    Create Dictionary
    ...    username=emilys
    ...    password=emilyspass

    ${response}=    POST
    ...    ${BASE_URL}/auth/login
    ...    json=${body}
    ...    expected_status=200

    Should Be Equal As Integers    ${response.status_code}    200
    Should Contain    ${response.text}    accessToken


Test 5 - Unauthorized Access - 401 Unauthorized
    ${response}=    GET
    ...    ${BASE_URL}/auth/me
    ...    expected_status=401

    Should Be Equal As Integers    ${response.status_code}    401

Test 304 Not Modified
    ${response}=    GET
    ...    https://httpbin.org/status/304
    ...    expected_status=304

    Should Be Equal As Integers    ${response.status_code}    304