*** Settings ***
Library           RequestsLibrary
Library           Collections
Resource          ../auth/bearer_token.robot

Test Setup      Get Bearer Token
*** Test Cases ***
Add Product to Cart
    [Documentation]    Test case to add a product to the shopper's cart
    Create Session    cart_session    ${BASE_URL}  verify=False
    ${header}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ${payload}=    Create Dictionary
    ...    productId=55
    ...    quantity=1
    ${response}=    POST On Session  cart_session   /shoppers/${SHOPPER_ID}/carts   headers=${header}  json=${payload}
    Should Be Equal As Integers    ${response.status_code}    201
    ${body}=    Set Variable    ${response.json()}
    Log To Console    ${body}
    ${item_id}=   Get From Dictionary    ${body}[data]   itemId
    Set Suite Variable    ${ITEM_ID}     ${item_id}
Get all products in Cart
    [Documentation]    Test case to fetch all products in the shopper's cart
    Create Session    cart_session    ${BASE_URL}  verify=False
    ${header}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ${response}=    GET On Session  cart_session   /shoppers/${SHOPPER_ID}/carts   headers=${header}
    Should Be Equal As Integers    ${response.status_code}  200
    ${body}=    Set Variable    ${response.json()}
    Log To Console    ${body}
Update product in cart
    [Documentation]    Test case to update the a product in the shopper's cart
    Create Session    cart_session    ${BASE_URL}  verify=False
    ${header}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ${payload}=    Create Dictionary
    ...    productId=51
    ...    quantity=2
    ${response}=    PUT On Session  cart_session   /shoppers/${SHOPPER_ID}/carts/${ITEM_ID}   headers=${header}  json=${payload}
    Should Be Equal As Integers    ${response.status_code}  200
    ${body}=    Set Variable    ${response.json()}
    Log To Console    ${body}
Delete a product from Cart
    [Documentation]    Test case to delete a product from the shopper's cart
    Create Session    cart_session    ${BASE_URL}  verify=False
    ${header}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ${response}=    DELETE On Session  cart_session   /shoppers/${SHOPPER_ID}/carts/55   headers=${header}
    Should Be Equal As Integers    ${response.status_code}  200
    Log To Console    Product with ID ${ITEM_ID} deleted from cart successfully