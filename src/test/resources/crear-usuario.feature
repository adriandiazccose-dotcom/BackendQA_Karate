
Feature: Generador de datos de usuario

  Scenario: Generar usuario con correo único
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
