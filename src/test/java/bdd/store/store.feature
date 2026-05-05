Feature: Gestión de Órdenes en Tienda (Store) - Petstore API

  Background:
    * def schemasValidator = read('classpath:resources/json/product/schemas.json')

  # ============================================================
  # CASOS POSITIVOS
  # ============================================================

  @CP01 @store @positivo @smoke
  Scenario: CP01 - Crear una orden de compra exitosamente
    * def bodyOrder = read('classpath:resources/json/product/requestOrder.json')
    Given url urlBase
    And path '/store/order'
    And request bodyOrder
    When method post
    Then status 200
    And match response.petId == bodyOrder.petId
    And match response.quantity == bodyOrder.quantity
    And match response.status == bodyOrder.status
    And match response.complete == bodyOrder.complete
    And match response == schemasValidator.schemaOrder

  @CP02 @store @positivo @smoke
  Scenario: CP02 - Consultar una orden por ID existente
    # Crear la orden primero
    * def bodyOrder = read('classpath:resources/json/product/requestOrder.json')
    Given url urlBase
    And path '/store/order'
    And request bodyOrder
    When method post
    Then status 200
    * def orderId = response.id

    # Consultar la orden creada
    Given url urlBase
    And path '/store/order/' + orderId
    When method get
    Then status 200
    And match response.id == orderId
    And match response.status == '#string'
    And match response == schemasValidator.schemaOrder

  @CP03 @store @positivo
  Scenario: CP03 - Consultar inventario de la tienda
    Given url urlBase
    And path '/store/inventory'
    When method get
    Then status 200
    And match response == '#object'
    And assert response != null

  @CP04 @store @positivo
  Scenario: CP04 - Crear orden con status 'placed' y validar campo complete en true
    Given url urlBase
    And path '/store/order'
    And request
      """
      {
        "petId": 200,
        "quantity": 5,
        "shipDate": "2026-03-20T10:00:00.000Z",
        "status": "placed",
        "complete": true
      }
      """
    When method post
    Then status 200
    And match response.status == 'placed'
    And match response.complete == true
    And match response == schemasValidator.schemaOrder

  @CP05 @store @positivo
  Scenario: CP05 - Crear orden con status 'delivered' y validar estructura completa
    Given url urlBase
    And path '/store/order'
    And request
      """
      {
        "petId": 300,
        "quantity": 1,
        "shipDate": "2026-03-20T12:00:00.000Z",
        "status": "delivered",
        "complete": false
      }
      """
    When method post
    Then status 200
    And match response.petId == 300
    And match response.quantity == 1
    And match response == schemasValidator.schemaOrder

  @CP06 @store @positivo
  Scenario: CP06 - Eliminar una orden existente
    # Crear la orden
    * def bodyOrder = read('classpath:resources/json/product/requestOrder.json')
    Given url urlBase
    And path '/store/order'
    And request bodyOrder
    When method post
    Then status 200
    * def orderId = response.id

    # Eliminar la orden creada
    Given url urlBase
    And path '/store/order/' + orderId
    When method delete
    Then status 200

  # ============================================================
  # CASOS NEGATIVOS
  # ============================================================

  @CP07 @store @negativo
  Scenario: CP07 - Consultar orden con ID inexistente (404)
    Given url urlBase
    And path '/store/order/999999999'
    When method get
    Then status 404
    And match response.message == 'Order not found'

  @CP08 @store @negativo
  Scenario: CP08 - Consultar orden con ID inválido no numérico (404 por NumberFormatException)
    Given url urlBase
    And path '/store/order/abc'
    When method get
    Then status 404
    And match response.type == 'unknown'
    And match response.message contains 'NumberFormatException'

  @CP09 @store @negativo
  Scenario: CP09 - Eliminar orden con ID inexistente (404)
    Given url urlBase
    And path '/store/order/999999999'
    When method delete
    Then status 404

  @CP10 @store @negativo
  Scenario: CP10 - Crear orden con body vacío valida que los campos sean defaults (API permisiva)
    Given url urlBase
    And path '/store/order'
    And request {}
    When method post
    Then status 200
    And match response.petId == 0
    And match response.quantity == 0
    And match response.complete == false

  @CP11 @store @negativo
  Scenario: CP11 - Crear orden con petId negativo valida que la API lo acepta (API permisiva)
    Given url urlBase
    And path '/store/order'
    And request
      """
      {
        "petId": -1,
        "quantity": 1,
        "shipDate": "2026-03-20T10:00:00.000Z",
        "status": "placed",
        "complete": false
      }
      """
    When method post
    Then status 200
    And match response.petId == -1



