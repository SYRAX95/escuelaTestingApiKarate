@regresion
Feature: Automatizar el backend de Pet Store

  Background:
    * url 'https://petstore.swagger.io/v2'
    * def jsonCrearMascota = read('classpath:example/jsonData/crearMascota.json')
    * def jsonEditMascota = read('classpath:example/jsonData/actualizarMascota.json')

  @TEST-1 @happypath
  Scenario: Verificar la creación de una nueva mascota en Pet Store - ok

    Given path 'pet'
    And request jsonCrearMascota
    When method post
    Then status 200
    And print response

  @TEST-2 @happypath
  Scenario Outline: Verificar el estado de la Mascota por los 3 estados que son available, sold y pending - ok

    Given path 'pet/findByStatus'
    And param status = '<status>'
    When method get
    Then status 200
    And print response

    Examples:
      | status     |
      | available  |
      | pending    |
      | sold       |

  @TEST-3
  Scenario: Verificar la actualizacion de una mascota en Pet Store previamente registrada - ok
    * def petCreation =
      """
          {
      "id": 0,
      "category": {
        "id": 0,
        "name": "string"
      },
      "name": "doggie",
      "photoUrls": [
        "string"
      ],
      "tags": [
        {
          "id": 0,
          "name": "string"
        }
      ],
      "status": "available"
    }
      """

    Given path 'pet'
    And request petCreation
    When method put
    Then status 200
    And print response

  @TEST-5
  Scenario Outline: Verificar la eliminación de la mascota por id - ok
    Given path 'pet/' + '<idPet>'
    When method delete
    Then status 200
    And print response

    Examples:
      | idPet     |
      | 1         |
      | 2         |
      | 3         |




    # clear
    # mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @TEST-1"