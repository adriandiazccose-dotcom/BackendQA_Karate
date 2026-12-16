
Feature: Pruebas de API de usuarios ServeRest

  Background:
    * url 'https://serverest.dev'
    * def usuarioSchema = read('classpath:usuarios/usuario-schema.json')

  Scenario: Consultar la lista de usuarios
    Given path 'usuarios'
    When method GET
    Then status 200
    And match response.usuarios == '#[]'
    And match each response.usuarios contains usuarioSchema

  Scenario: Registrar, consultar, actualizar y eliminar un usuario
    * def email = 'qa_' + java.util.UUID.randomUUID() + '@test.com'
    * def usuario =
      """
      {
        "nome": "Usuario QA",
        "email": "#(email)",
        "password": "Prueba123",
        "administrador": "true"
      }
      """

    * match usuario == usuarioSchema

    Given path 'usuarios'
    And request usuario
    When method POST
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    And match response._id == '#string'
    * def idUsuario = response._id

    # Consultar usuario registrado
    Given path 'usuarios', idUsuario
    When method GET
    Then status 200
    And match response._id == idUsuario
    And match response.nome == 'Usuario QA'

    # Actualizar usuario
    Given path 'usuarios', idUsuario
    And request
      """
      {
        "nome": "Usuario QA Actualizado",
        "email": "#(email)",
        "password": "Prueba123",
        "administrador": "true"
      }
      """
    When method PUT
    Then status 200
    And match response.message == 'Registro alterado com sucesso'

    # Verificar actualización
    Given path 'usuarios', idUsuario
    When method GET
    Then status 200
    And match response.nome == 'Usuario QA Actualizado'

    # Eliminar usuario
    Given path 'usuarios', idUsuario
    When method DELETE
    Then status 200
    And match response.message == 'Registro excluído com sucesso'

  Scenario: No permitir registrar usuarios con correo duplicado
    * def emailDuplicado = 'qa_' + java.util.UUID.randomUUID() + '@test.com'
    * def usuarioDuplicado =
      """
      {
        "nome": "Usuario QA Duplicado",
        "email": "#(emailDuplicado)",
        "password": "Prueba123",
        "administrador": "true"
      }
      """

    Given path 'usuarios'
    And request usuarioDuplicado
    When method POST
    Then status 201
    * def idUsuario = response._id

    Given path 'usuarios'
    And request usuarioDuplicado
    When method POST
    Then status 400
    And match response.message == 'Este email já está sendo usado'

    # Limpiar usuario creado
    Given path 'usuarios', idUsuario
    When method DELETE
    Then status 200

  Scenario: No permitir registrar usuario sin correo
    * def usuarioSinEmail =
      """
      {
        "nome": "Usuario Sin Correo",
        "password": "Prueba123",
        "administrador": "true"
      }
      """

    Given path 'usuarios'
    And request usuarioSinEmail
    When method POST
    Then status 400
    And match response.email == 'email é obrigatório'
