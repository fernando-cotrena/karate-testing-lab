Feature: Product Search

Background:
  * url 'https://automationexercise.com/api'

Scenario: Validate product search results
  Given path 'searchProduct'
  And request { search_product: 'top' }
  When method post
  Then status 200

 
