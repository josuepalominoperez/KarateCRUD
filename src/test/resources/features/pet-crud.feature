Feature: Pet Store CRUD

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'

  @smoke @create
  Scenario Outline: Create pets

    * def data = __row
    * def requestBody = read('classpath:data/create-pet.json')

    Given path 'pet'
    And request requestBody
    When method post
    Then status 200

    # Validaciones corrigiendo tipos
    And match response.id == '#number'
    And match response.id == data.id * 1
    And match response.name == data.name
    And match response.status == data.status
    And match response.category.id == data.categoryId * 1
    And match response.category.name == data.categoryName
    And match response.tags[0].id == data.tagId * 1
    And match response.tags[0].name == data.tagName

    Examples:
      | id | categoryId | categoryName | name  | photoUrl        | tagId | tagName  | status    |
      |101 | 1          | Dogs         | Rocky | http://img1.com | 10    | friendly | available |
      |102 | 2          | Cats         | Mimi  | http://img2.com | 20    | cute     | sold      |