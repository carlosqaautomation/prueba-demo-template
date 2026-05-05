Feature: Gestión de Mascotas (Pet) - Petstore API

  Background:
    * def schemasValidator = read('classpath:resources/json/product/schemas.json')

  # ============================================================
  # CASOS POSITIVOS
  # ============================================================

  @CP01 @pet @positivo @smoke
  Scenario: CP01 - Agregar una nueva mascota exitosamente
    * def bodyPet = read('classpath:resources/json/pet/requestAddPet.json')
    Given url urlBase
    And path '/pet'
    And request bodyPet
    When method post
    Then status 200
    And match response.id == bodyPet.id
    And match response.name == bodyPet.name
    And match response.status == bodyPet.status

  @CP02 @pet @positivo
  Scenario: CP02 - Actualizar una mascota existente exitosamente
    * def bodyPet = read('classpath:resources/json/pet/requestUpdatePet.json')
    Given url urlBase
    And path '/pet'
    And request bodyPet
    When method put
    Then status 200
    And match response.id == bodyPet.id
    And match response.name == bodyPet.name
    And match response.status == bodyPet.status

  @CP03 @pet @positivo @smoke
  Scenario: CP03 - Buscar mascota por ID existente
    Given url urlBase
    And path '/pet/100'
    When method get
    Then status 200
    And match response.id == 100
    And match response.name == '#string'
    And match response.status == '#string'

  @CP04 @pet @positivo
  Scenario: CP04 - Buscar mascotas por status 'available'
    Given url urlBase
    And path '/pet/findByStatus'
    And param status = 'available'
    When method get
    Then status 200
    And match response == '#array'
    And match each response[*].status == 'available'

  @CP05 @pet @positivo
  Scenario: CP05 - Buscar mascotas por status 'pending'
    Given url urlBase
    And path '/pet/findByStatus'
    And param status = 'pending'
    When method get
    Then status 200
    And match response == '#array'
    And match each response[*].status == 'pending'

  @CP06 @pet @positivo
  Scenario: CP06 - Buscar mascotas por status 'sold'
    Given url urlBase
    And path '/pet/findByStatus'
    And param status = 'sold'
    When method get
    Then status 200
    And match response == '#array'
    And match each response[*].status == 'sold'

  @CP07 @pet @positivo
  Scenario: CP07 - Eliminar una mascota existente
    # Primero crear la mascota
    * def bodyPet = read('classpath:resources/json/pet/requestAddPet.json')
    Given url urlBase
    And path '/pet'
    And request bodyPet
    When method post
    Then status 200
    * def petId = response.id

    # Luego eliminarla
    Given url urlBase
    And path '/pet/' + petId
    And header api_key = 'special-key'
    When method delete
    Then status 200

  # ============================================================
  # CASOS NEGATIVOS
  # ============================================================

  @CP08 @pet @negativo
  Scenario: CP08 - Buscar mascota con ID inexistente (404)
    Given url urlBase
    And path '/pet/999999999'
    When method get
    Then status 404
    And match response.message == 'Pet not found'

  @CP09 @pet @negativo
  Scenario: CP09 - Buscar mascotas con status inválido
    Given url urlBase
    And path '/pet/findByStatus'
    And param status = 'invalidStatus'
    When method get
    Then status 200
    And match response == '#array'
    And assert response.length == 0

  @CP10 @pet @negativo
  Scenario: CP10 - Agregar mascota con body vacío (405)
    Given url urlBase
    And path '/pet'
    And request {}
    When method post
    Then status 405

  @CP11 @pet @negativo
  Scenario: CP11 - Actualizar mascota con ID inexistente
    Given url urlBase
    And path '/pet'
    And request { "id": 999999999, "name": "ghost", "photoUrls": ["url"], "status": "available" }
    When method put
    Then status 404

  @CP12 @pet @negativo
  Scenario: CP12 - Eliminar mascota con ID inexistente
    Given url urlBase
    And path '/pet/999999999'
    And header api_key = 'special-key'
    When method delete
    Then status 404

