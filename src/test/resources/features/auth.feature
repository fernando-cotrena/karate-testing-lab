Feature: Authentication API tests

  Background:
    * url karate.get('baseUrl')

  Scenario: Validate failed login shows correct error message
    Given path 'verifyLogin'
    And form field email = 'fakeuser@test.com'
    And form field password = 'wrongpass'
    When method post
    Then status 200
    And match response ==
    """
    {
      responseCode: 404,
      message: 'User not found!'
    }
    """
    

  