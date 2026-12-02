
Feature: General email request validation

  Background:
    * url baseUrl
    * path 'api/email/send'
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  Scenario: Reject an invalid recipient email
    Given request
      """
      {
        "to": "not-an-email",
        "subject": "Invalid recipient test",
        "message": "This request must be rejected."
      }
      """
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'
    And match response.to == 'Invalid email address'

  Scenario: Reject missing required fields
    Given request {}
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'
    And match response.to == 'Recipient email is required'
    And match response.subject == 'Subject is required'
    And match response.message == 'Invalid request'
