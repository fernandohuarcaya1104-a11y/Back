Feature: Eliminar usuario

  Background:
    * url baseUrl


  Scenario Outline: Eliminar usuario válido
#    PASO 1 : Registrar un nuevo usuario para eliminarlo posteriormente
    Given path '/usuarios'
    And request { "nome": "<nombre>", "email": "<email>", "password": "<password>", "administrador": "<administrador>" }
    When method post
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    * def userId = response._id

#    PASO 2 : Eliminar el usuario registrado
    Given path '/usuarios/' + userId
    When method delete
    Then status 200
    And match response.message == "Registro excluído com sucesso"
    Examples:
      | nombre  | email                | password | administrador |
      | Claudia | Claudia@pacifico.com | AlvaFig  | true          |


  Scenario: Eliminar usuario con carrito
    Given path '/usuarios/0uxuPY0cbmQhpEz1'
    When method delete
    Then status 400
    And match response.message == "Não é permitido excluir usuário com carrinho cadastrado"
