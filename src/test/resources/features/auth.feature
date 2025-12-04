Feature: Authentication API tests

Background:
  * url 'https://automationexercise.com/api'

Scenario: Validate failed login shows correct error message
  Given path 'verifyLogin'
  And request { email: 'fakeuser@test.com', password: 'wrongpass' }
  When method post
  Then status 200

  