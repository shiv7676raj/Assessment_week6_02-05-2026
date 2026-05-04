*** Settings ***
Library           RequestsLibrary
Library           Collections
Resource          ../auth/bearer_token.robot

Test Setup      Get Bearer Token
*** Test Cases ***
Shopper Login
    [Documentation]    Test case to verify shopper login functionality
    Create Session    shopper_session    ${BASE_URL}  verify=False
    ${payload}=    Create Dictionary
    ...    email=${USER_EMAIL}
    ...    password=${USER_PASSWORD}
    ...    role=${USER_ROLE}
    ${response}=    POST On Session  shopper_session   /users/login  json=${payload}
    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=    Set Variable    ${response.json()}
    ${fetched_email}=   Get From Dictionary    ${body}[data]    email
    Should Be Equal    ${fetched_email}    ${USER_EMAIL}
Find Shopper Data by Shopper ID
    [Documentation]    Test case to fetch shopper data using shopper ID
    Create Session    shopper_session    ${BASE_URL}  verify=False
    ${header}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ${response}=    GET On Session  shopper_session   /shoppers/${SHOPPER_ID}   headers=${header}
    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=    Set Variable    ${response.json()}
    Log To Console    ${body}
Update Shopper Details
    [Documentation]    Test case to update shopper details
    Create Session    shopper_session    ${BASE_URL}  verify=False
    ${header}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ${payload}=    Create Dictionary
    ...    city=Bengaluru
    ...    country=India
    ...    email=${USER_EMAIL}
    ...    firstName=Oggy
    ...    gender=MALE
    ...    lastName=Singh
    ...    password=123@tony
    ...    phone=9876543210
    ...    state=KA
    ...    zoneId=ALPHA
    ${response}=    PATCH On Session  shopper_session   /shoppers/${SHOPPER_ID}   headers=${header}  json=${payload}
    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=    Set Variable    ${response.json()}
    Log To Console    ${body}