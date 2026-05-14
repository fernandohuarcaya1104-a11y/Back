Feature: Registro

  Background:
    * url baseUrl


  Scenario Outline: Registrar usuario válido
    Given path '/usuarios'
    And request { "nome": "<nombre>", "email": "<email>", "password": "<password>", "administrador": "<administrador>" }
    When method post
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    * def userId = response._id
    Examples:
      | nombre | email                | password | administrador |
      | Carlos | Test345@pacifico.com | 111111   | true          |


  Scenario Outline: Registrar usuario duplicado
    Given path '/usuarios'
    And request { "nome": "<nombre>", "email": "<email>", "password": "<password>", "administrador": "<administrador>" }
    When method post
    Then status 400
    And match response.message == 'Este email já está sendo usado'
    Examples:
      | nombre | email                | password | administrador |
      | Carlos | Test345@pacifico.com | 111111   | true          |
