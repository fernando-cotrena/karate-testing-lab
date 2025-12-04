Feature: Products API tests

  Background:
    * url karate.get('baseUrl')
  Scenario: Validate product list response
    Given path 'productsList'
    When method get
    Then status 200
    * print karate.pretty(response)
    And match response.responseCode == 200
    And match response.products != []
    And match each response.products == 
    """
    {
    id: '#number',
    name: '#string',
    price: '#string',
    brand: '#string',
    category: {
      usertype: { usertype: '#string' },
      category: '#string'
    }
    }
    """


