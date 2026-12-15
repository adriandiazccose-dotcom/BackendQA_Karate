
Feature: Consultar lista de usuarios en ServeRest

  Background:
    * url 'https://serverest.dev'

  Scenario: Consultar la lista de usuarios
    Given path 'usuarios'
    When method GET
    Then status 200
    And match response.usuarios == '#[]'
