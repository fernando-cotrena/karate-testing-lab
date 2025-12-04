Feature: Products API tests

Background:
  * configure logPrettyResponse = true
  * url 'https://automationexercise.com/api'

Scenario: Validate product list structure and data
  Given path 'productsList'
  When method get
  Then status 200

