Feature: busqueda

  Background:
    * url baseUrl


  Scenario: Buscar usuario por ID
#    PASO 1 : Obtener el ID de un usuario existente
    Given path '/usuarios'
    When method get
    Then status 200
    * def Id = response.usuarios[0]._id

#  PASO 2 : Buscar el usuario por ID
    Given path '/usuarios/' + Id
    When method get
    Then status 200
    And match response contains { nome: '#string', email: '#string' }


  Scenario: Buscar usuario inexistente
    Given path '/usuarios/GH3Sxd2TG0cbmQ123123'
    When method get
    Then status 400

