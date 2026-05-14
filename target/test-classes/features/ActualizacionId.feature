Feature: actualizacion
  Background:
    * url baseUrl


  Scenario Outline: Actualizar usuario válido
#    PASO 1 : Registrar un nuevo usuario para actualizarlo posteriormente
    Given path '/usuarios'
    And request { "nome": "<nombre>", "email": "<email>", "password": "<password>", "administrador": "<administrador>" }
    When method post
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    * def userId = response._id

#    PASO 2 : Actualizar el usuario registrado
    Given path '/usuarios/' + userId
    And request { "nome": "<nombreUpdate>", "email": "<email>", "password": "<password>", "administrador": "<administrador>" }
    When method put
    Then status 200
    And match response.message == "Registro alterado com sucesso"
    Examples:
      | nombre    | nombreUpdate | email             | password | administrador |
      | Alexandra | Claudia      | Ale2@pacifico.com | 111111   | true          |


  Scenario Outline: Actualizar usuario con correo existente
    Given path '/usuarios'
    And request { "nome": "<nombre>", "email": "<email>", "password": "<password>", "administrador": "<administrador>" }
    When method post
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    * def userId = response._id

    Given path '/usuarios/' + userId
    And request { "nome": "<nombre>", "email": "<emailUpdate>", "password": "<password>", "administrador": "<administrador>" }
    When method put
    Then status 400
    And match response.message == "Este email já está sendo usado"
    Examples:
      | emailUpdate       | nombre    | email                    | password | administrador |
      | Ale2@pacifico.com | Alejandra | Actualizar1@pacifico.com | 111111   | true          |