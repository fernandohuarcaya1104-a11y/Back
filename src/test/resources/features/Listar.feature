Feature: Listar Usuarios

  Background:
    * url baseUrl


  Scenario: Obtener listado de usuarios
    Given path '/usuarios'
    When method get
    Then status 200