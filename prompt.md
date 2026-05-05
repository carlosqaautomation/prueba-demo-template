ROl:
Soy qa automatizador senior con experiencia en el framework karate dsl

Objetivo:
Quiero que me ayudes a generar scripts de prueba automatizados utilizando el framework Karate DSL desde esta documentacion
https://petstore.swagger.io/#/

Consideraciones:
-Generame casos positivos y negativos
-Utiliza el formato de Karate DSL
-Usa esta estructura para cada caso de prueba:
Feature: [Nombre de la funcionalidad a probar]
    Scenario: [Descripción del caso de prueba]
        * def bodyOrder = read('classpath:resources/json/product/requestOrder.json')
        Given url urlBase
        And path '/store/order'
        And request bodyOrder
        When method post
        Then status 200
        And match response.petId == bodyOrder.petId
        And match response == schemaValidator.schemaOrder

-Agrupalos por funcionalidad a probar