Feature: Registro de Usuario - Petstore API

  Background:
    * def schemasValidator = read('classpath:resources/json/product/schemas.json')

  # ============================================================
  # CASOS POSITIVOS
  # ============================================================

  @CP01 @auth @register @positivo @smoke
  Scenario: CP01 - Registrar un nuevo usuario exitosamente
    * def bodyUser = read('classpath:resources/json/user/requestCreateUser.json')
    Given url urlBase
    And path '/user'
    And request bodyUser
    When method post
    Then status 200
    And match response.code == 200
    And match response.type == 'unknown'
    And match response.message == '#string'

  @CP02 @auth @register @positivo
  Scenario: CP02 - Registrar usuario y verificar que puede hacer login
    * def bodyUser = read('classpath:resources/json/user/requestCreateUser.json')

    # Paso 1: Registrar usuario
    Given url urlBase
    And path '/user'
    And request bodyUser
    When method post
    Then status 200

    # Paso 2: Verificar login con las credenciales registradas
    Given url urlBase
    And path '/user/login'
    And param username = bodyUser.username
    And param password = bodyUser.password
    When method get
    Then status 200
    And match response.code == 200

  @CP03 @auth @register @positivo
  Scenario: CP03 - Registrar usuario con array (createWithArray)
    Given url urlBase
    And path '/user/createWithArray'
    And request
      """
      [
        {
          "id": 9001,
          "username": "reg_user_01",
          "firstName": "Register",
          "lastName": "UserOne",
          "email": "reg1@qateam.com",
          "password": "Reg2026!",
          "phone": "+57300000030",
          "userStatus": 1
        }
      ]
      """
    When method post
    Then status 200
    And match response.code == 200

  @CP04 @auth @register @positivo
  Scenario: CP04 - Registrar usuario con lista (createWithList)
    Given url urlBase
    And path '/user/createWithList'
    And request
      """
      [
        {
          "id": 9002,
          "username": "reg_user_02",
          "firstName": "Register",
          "lastName": "UserTwo",
          "email": "reg2@qateam.com",
          "password": "Reg2026!",
          "phone": "+57300000031",
          "userStatus": 1
        }
      ]
      """
    When method post
    Then status 200
    And match response.code == 200

  # ============================================================
  # CASOS NEGATIVOS
  # ============================================================

  @CP05 @auth @register @negativo
  Scenario: CP05 - Registrar usuario con body vacío
    Given url urlBase
    And path '/user'
    And request {}
    When method post
    Then status 200
    And match response.code == 200

  @CP06 @auth @register @negativo
  Scenario: CP06 - Consultar usuario recién registrado con username incorrecto
    Given url urlBase
    And path '/user/usuario_que_no_existe_xyz999'
    When method get
    Then status 404
    And match response.message == 'User not found'

