Feature: Product Search

  Background:
    * url karate.get('baseUrl')
  Scenario Outline: Validate product search results
    Given path 'searchProduct'
    And form field search_product = product
    When method post
    Then status 200
    * print karate.pretty(response)
    
    Examples:
      |product|
      |jean|
      |top|
 
