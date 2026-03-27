*** Settings ***
Library           SeleniumLibrary
Test Setup        Abrir Demoblaze
Test Teardown     Cerrar Navegador

*** Variables ***
${URL}                  https://www.demoblaze.com/
${NAVEGADOR}            Chrome
${USUARIO}              dsasz
${CONTRASENA}           dsasz
${CONTRASENA_INVALIDA}  invalid_password

*** Keywords ***
Abrir Demoblaze
    Open Browser    ${URL}    ${NAVEGADOR}
    Maximize Browser Window

Cerrar Navegador
    Close Browser

Iniciar Sesion
    [Arguments]    ${usuario}    ${contrasena}
    Wait Until Element Is Visible    id:login2
    Click Element    id:login2
    Wait Until Element Is Visible    id:loginusername
    Input Text       id:loginusername    ${usuario}
    Input Text       id:loginpassword    ${contrasena}
    Click Button     xpath=//button[text()='Log in']
    Sleep    2s

Cerrar Sesion
    Wait Until Element Is Visible    id:logout2    timeout=5s
    Click Element    id:logout2

Agregar Producto Al Carrito
    [Arguments]    ${nombre_producto}
    Wait Until Element Is Visible    xpath=//a[text()='${nombre_producto}']
    Click Element    xpath=//a[text()='${nombre_producto}']
    Wait Until Element Is Visible    xpath=//a[contains(text(),'Add to cart')]
    Click Element    xpath=//a[contains(text(),'Add to cart')]
    Sleep    2s
    Handle Alert    ACCEPT

Ir Al Carrito
    Click Element    id:cartur

*** Test Cases ***
TC_001_Inicio_De_Sesion_Exitoso
    Iniciar Sesion    ${USUARIO}    ${CONTRASENA}
    Wait Until Element Is Visible    id=nameofuser    timeout=10s
    Element Should Contain    id:nameofuser    Welcome  ${USUARIO}

TC_002_Inicio_De_Sesion_Fallido
    Iniciar Sesion    ${USUARIO}    ${CONTRASENA_INVALIDA}
    Alert Should Be Present    Wrong password.

TC_003_Cierre_De_Sesion_Exitoso
    Iniciar Sesion    ${USUARIO}    ${CONTRASENA}
    Wait Until Element Is Visible    id:nameofuser
    Cerrar Sesion
    Wait Until Element Is Visible    id:login2
    Element Should Be Visible    id:login2

TC_004_Agregar_Producto_Al_Carrito
    Agregar Producto Al Carrito    Samsung galaxy s6
    Ir Al Carrito
    Wait Until Page Contains    Samsung galaxy s6    timeout=5s
    Page Should Contain    Samsung galaxy s6

TC_005_Eliminar_Producto_Del_Carrito
    Agregar Producto Al Carrito    Nokia lumia 1520
    Ir Al Carrito
    Wait Until Page Contains    Nokia lumia 1520
    Click Element    xpath=//td[text()='Nokia lumia 1520']/following-sibling::td/a[text()='Delete']
    Wait Until Page Does Not Contain    Nokia lumia 1520    timeout=5s
    Page Should Not Contain    Nokia lumia 1520

TC_006_Navegar_A_Categoria_Laptops
    Wait Until Element Is Visible    xpath=//a[text()='Laptops']
    Click Element    xpath=//a[text()='Laptops']
    Wait Until Element Is Visible    xpath=//a[text()='Sony vaio i5']    timeout=5s
    Wait Until Element Is Visible    xpath=//a[text()='MacBook air']    timeout=5s
    Page Should Contain    Sony vaio i5
    Page Should Contain    MacBook air

TC_007_Enviar_Mensaje_De_Contacto
    Wait Until Element Is Visible    xpath=//a[text()='Contact']
    Click Element    xpath=//a[text()='Contact']
    Wait Until Element Is Visible    id:recipient-email
    Input Text    id:recipient-email    prueba@ejemplo.com
    Input Text    id:recipient-name     Usuario de Prueba
    Input Text    id:message-text       Hola, este es un mensaje de prueba.
    Click Button    xpath=//button[text()='Send message']
    Sleep    2s
    Handle Alert    ACCEPT

TC_008_Ver_Detalles_De_Producto
    Wait Until Element Is Visible    xpath=//a[text()='Iphone 6 32gb']
    Click Element    xpath=//a[text()='Iphone 6 32gb']
    Wait Until Page Contains    Product description    timeout=5s
    Page Should Contain    Iphone 6 32gb
    Page Should Contain Element    xpath=//a[contains(text(),'Add to cart')]