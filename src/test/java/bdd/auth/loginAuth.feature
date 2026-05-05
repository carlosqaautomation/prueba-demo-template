Feature: Login de Usuario - Petstore API

  Background:
    * def schemasValidator = read('classpath:resources/json/product/schemas.json')

  # ============================================================
  # CASOS POSITIVOS
  # ============================================================

  @CP01 @auth @login @positivo @smoke
  Scenario: CP01 - Login exitoso con credenciales válidas
    Given url urlBase
    And path '/user/login'
    And param username = 'qauser2026'
    And param password = 'QAteam2026!'
    When method get
    Then status 200
    And match response.code == 200
    And match response.type == 'unknown'
    And match response.message == '#string'

  @CP02 @auth @login @positivo
  Scenario: CP02 - Login exitoso y validar header X-Rate-Limit presente
    Given url urlBase
    And path '/user/login'
    And param username = 'qauser2026'
    And param password = 'QAteam2026!'
    When method get
    Then status 200
    And match responseHeaders['X-Rate-Limit'] != null
    And match responseHeaders['X-Expires-After'] != null

  @CP03 @auth @login @positivo
  Scenario: CP03 - Login y validar que el token de sesión es un string
    Given url urlBase
    And path '/user/login'
    And param username = 'test'
    And param password = 'abc123'
    When method get
    Then status 200
    And match response.message == '#string'

  # ============================================================
  # CASOS NEGATIVOS
  # ============================================================

  @CP04 @auth @login @negativo
  Scenario: CP04 - Login con contraseña incorrecta (400)
    Given url urlBase
    And path '/user/login'
    And param username = 'qauser2026'
    And param password = 'wrongpassword'
    When method get
    Then status 400

  @CP05 @auth @login @negativo
  Scenario: CP05 - Login sin enviar parámetros (400)
    Given url urlBase
    And path '/user/login'
    When method get
    Then status 400

  @CP06 @auth @login @negativo
  Scenario: CP06 - Login con username vacío (400)
    Given url urlBase
    And path '/user/login'
    And param username = ''
    And param password = 'QAteam2026!'
    When method get
    Then status 400

