*** Settings ***
Library           RequestsLibrary
Library           Collections
Resource          ../auth/bearer_token.robot

Test Setup      Get Bearer Token
*** Test Cases ***
Add New Address
    [Documentation]    Test case to add a new address for the shopper
    Create Session    address_session    ${BASE_URL}  verify=False
    ${header}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ${payload}=    Create Dictionary
    ...    addressId=101
    ...    buildingInfo=Apt 4B
    ...    city=Bengaluru
    ...    country=India
    ...    landmarlk=Near Central Park
    ...    name=Home
    ...    phone=9876543210
    ...    pincode=560001
    ...    state=KA
    ...    streetInfo=123 Main St
    ...    type=string
    ${response}=    POST On Session  address_session   /shoppers/${SHOPPER_ID}/address   headers=${header}  json=${payload}
    Should Be Equal As Integers    ${response.status_code}    201
    ${body}=    Set Variable    ${response.json()}
    Log To Console    ${body}
    ${address_id}=   Get From Dictionary    ${body}[data]   addressId
    Set Suite Variable    ${ADDRESS_ID}     ${address_id}
Get All Addresses
    [Documentation]    Test case to fetch all addresses
    Create Session    address_session    ${BASE_URL}  verify=False
    ${header}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ${response}=    GET On Session  address_session   /shoppers/${SHOPPER_ID}/address   headers=${header}
    Should Be Equal As Integers    ${response.status_code}  200
    ${body}=    Set Variable    ${response.json()}
    Log To Console    ${body}
Get a particular address by address ID
    [Documentation]    Test case to fetch a particular address using address ID
    Create Session    address_session    ${BASE_URL}  verify=False
    ${header}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ${response}=    GET On Session  address_session   /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}   headers=${header}
    Should Be Equal As Integers    ${response.status_code}  200
    ${body}=    Set Variable    ${response.json()}
    Log To Console    ${body}
Update an added address
    [Documentation]    Test case to update an added address
    Create Session    address_session    ${BASE_URL}  verify=False
    ${header}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ${payload}=    Create Dictionary
    ...    addressId=1011
    ...    buildingInfo=Ashiyan Homes
    ...    city=Pune
    ...    country=India
    ...    landmarlk=Near Pacific mall
    ...    name=Office
    ...    phone=9876543210
    ...    pincode=432102
    ...    state=MH
    ...    streetInfo=Nehru Street
    ...    type=string
    ${response}=    PUT On Session  address_session   /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}   headers=${header}  json=${payload}
    Should Be Equal As Integers    ${response.status_code}  200
    ${body}=    Set Variable    ${response.json()}
    Log To Console    ${body}
Delete an added address
    [Documentation]    Test case to delete an added address
    Create Session    address_session    ${BASE_URL}  verify=False
    ${header}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ${response}=    DELETE On Session  address_session   /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}   headers=${header}
    Should Be Equal As Integers    ${response.status_code}  204
    Log To Console    Address with ID ${ADDRESS_ID} deleted successfully