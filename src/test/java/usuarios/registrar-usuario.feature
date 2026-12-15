
Feature: Registrar usuarios en ServeRest

  Background:
    * url 'https://serverest.dev'

  Scenario: Registrar un usuario con datos válidos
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

    Given path 'usuarios'
    And request usuario
    When method POST
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    And match response._id == '#string'
