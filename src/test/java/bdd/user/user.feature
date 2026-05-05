Feature: Gestión de Usuarios (User) - Petstore API

  Background:
    * def schemasValidator = read('classpath:resources/json/product/schemas.json')

  # ============================================================
  # CASOS POSITIVOS
  # ============================================================

  @CP01 @user @positivo @smoke
  Scenario: CP01 - Crear un usuario exitosamente
    * def bodyUser = read('classpath:resources/json/user/requestCreateUser.json')
    Given url urlBase
    And path '/user'
    And request bodyUser
    When method post
    Then status 200
    And match response.code == 200
    And match response.type == 'unknown'
    And match response.message == '#string'

  @CP02 @user @positivo @smoke
  Scenario: CP02 - Obtener un usuario por username existente
    * def bodyUser = read('classpath:resources/json/user/requestCreateUser.json')

    # Crear usuario primero
    Given url urlBase
    And path '/user'
    And request bodyUser
    When method post
    Then status 200

    # Consultar el usuario creado
    Given url urlBase
    And path '/user/' + bodyUser.username
    When method get
    Then status 200
    And match response.username == bodyUser.username
    And match response.email == bodyUser.email
    And match response == schemasValidator.schemaUser

  @CP03 @user @positivo
  Scenario: CP03 - Actualizar un usuario existente
    * def bodyUser = read('classpath:resources/json/user/requestCreateUser.json')
    * def bodyUpdate = read('classpath:resources/json/user/requestUpdateUser.json')

    # Crear usuario
    Given url urlBase
    And path '/user'
    And request bodyUser
    When method post
    Then status 200

    # Actualizar usuario
    Given url urlBase
    And path '/user/' + bodyUser.username
    And request bodyUpdate
    When method put
    Then status 200
    And match response.code == 200

  @CP04 @user @positivo @smoke
  Scenario: CP04 - Login de usuario con credenciales válidas
    * def bodyUser = read('classpath:resources/json/user/requestCreateUser.json')
    Given url urlBase
    And path '/user/login'
    And param username = bodyUser.username
    And param password = bodyUser.password
    When method get
    Then status 200
    And match response.code == 200
    And match response.message == '#string'
    And match responseHeaders['X-Rate-Limit'] != null

  @CP05 @user @positivo
  Scenario: CP05 - Logout de usuario autenticado
    Given url urlBase
    And path '/user/logout'
    When method get
    Then status 200
    And match response.code == 200

  @CP06 @user @positivo
  Scenario: CP06 - Crear lista de usuarios con array
    Given url urlBase
    And path '/user/createWithArray'
    And request
      """
      [
        {
          "id": 6001,
          "username": "user_array_01",
          "firstName": "User",
          "lastName": "One",
          "email": "user1@qateam.com",
          "password": "pass1234",
          "phone": "+57300000010",
          "userStatus": 1
        },
        {
          "id": 6002,
          "username": "user_array_02",
          "firstName": "User",
          "lastName": "Two",
          "email": "user2@qateam.com",
          "password": "pass5678",
          "phone": "+57300000011",
          "userStatus": 1
        }
      ]
      """
    When method post
    Then status 200
    And match response.code == 200

  @CP07 @user @positivo
  Scenario: CP07 - Crear lista de usuarios con lista
    Given url urlBase
    And path '/user/createWithList'
    And request
      """
      [
        {
          "id": 7001,
          "username": "user_list_01",
          "firstName": "Lista",
          "lastName": "Uno",
          "email": "lista1@qateam.com",
          "password": "pass9999",
          "phone": "+57300000020",
          "userStatus": 1
        }
      ]
      """
    When method post
    Then status 200
    And match response.code == 200

  @CP08 @user @positivo
  Scenario: CP08 - Eliminar un usuario existente
    * def bodyUser = read('classpath:resources/json/user/requestCreateUser.json')

    # Crear usuario
    Given url urlBase
    And path '/user'
    And request bodyUser
    When method post
    Then status 200

    # Eliminar usuario
    Given url urlBase
    And path '/user/' + bodyUser.username
    When method delete
    Then status 200

  # ============================================================
  # CASOS NEGATIVOS
  # ============================================================

  @CP09 @user @negativo
  Scenario: CP09 - Obtener usuario con username inexistente (404)
    Given url urlBase
    And path '/user/usuarioinexistente99999'
    When method get
    Then status 404
    And match response.message == 'User not found'

  @CP10 @user @negativo
  Scenario: CP10 - Login con contraseña incorrecta (400)
    Given url urlBase
    And path '/user/login'
    And param username = 'qauser2026'
    And param password = 'wrongpassword'
    When method get
    Then status 400

  @CP11 @user @negativo
  Scenario: CP11 - Login sin enviar parámetros (400)
    Given url urlBase
    And path '/user/login'
    When method get
    Then status 400

  @CP12 @user @negativo
  Scenario: CP12 - Eliminar usuario inexistente (404)
    Given url urlBase
    And path '/user/usuarioinexistente99999'
    When method delete
    Then status 404

  @CP13 @user @negativo
  Scenario: CP13 - Actualizar usuario con username inexistente
    Given url urlBase
    And path '/user/usuarioinexistente99999'
    And request
      """
      {
        "id": 0,
        "username": "usuarioinexistente99999",
        "firstName": "Fake",
        "lastName": "User",
        "email": "fake@qateam.com",
        "password": "pass",
        "phone": "000",
        "userStatus": 0
      }
      """
    When method put
    Then status 404

