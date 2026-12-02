
Feature: General Email API Success Testing

  Background:
    * url baseUrl
    * def recipient = karate.properties['testRecipient']

  Scenario: Successfully send a general email
    Given path '/api/email/send'
    And request
      """
      {
        "to": "#(recipient)",
        "subject": "Karate Email API Test",
        "message": "This email was sent through a Karate API test."
      }
      """
    When method post
    Then status 200
    And match response.status == 'SUCCESS'
    And match response.message == 'Email sent successfully'
