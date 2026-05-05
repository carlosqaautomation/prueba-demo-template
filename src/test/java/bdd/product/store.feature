Feature: Casos de ejemplo

  Background:
    * def schemasValidator = read('classpath:resources/json/product/schemas.json')

  Scenario: CP01- Crear orden
    * def bodyOrder = read('classpath:resources/json/product/requestOrder.json')

    Given url urlBase
    And path '/store/order'
    And request bodyOrder
    When method post
    Then status 200
    And match response.petId == bodyOrder.petId
    And match response == schemaValidator.schemaOrder


  Scenario: CP02 - Conexion a BD/DB
    * def db = Java.type('resources.utils.DbUtils')
    * def username = 'carlos'
    * def responsedb = db.getUserName(username)
    * print responsedb
    
    
  Scenario: CP03 - Listar usuario y validar en BD
    * def username = "carlos123"
    Given url urlBase
    And path "user/"+username
    When method get
    Then status 200
    * def db = Java.type('resources.utils.DbUtils')
    * def responsedb = db.getUserName(username)
    And match response.firstname == responsedb