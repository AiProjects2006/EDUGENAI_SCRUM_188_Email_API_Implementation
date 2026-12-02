Feature: OTP email request validation

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  Scenario: Reject an invalid recipient email
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "not-an-email",
        "otp": "483921",
        "purpose": "REGISTRATION",
        "expiryMinutes": 5
      }
      """
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'
    And match response.to == 'Invalid recipient email'

  Scenario: Reject a missing OTP
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "student@example.test",
        "purpose": "REGISTRATION",
        "expiryMinutes": 5
      }
      """
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'
    And match response.otp == 'OTP is required'

  Scenario: Reject an OTP containing letters
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "student@example.test",
        "otp": "12AB56",
        "purpose": "REGISTRATION",
        "expiryMinutes": 5
      }
      """
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'
    And match response.otp == 'OTP must contain exactly six numeric digits'

  Scenario: Reject an OTP shorter than six digits
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "student@example.test",
        "otp": "12345",
        "purpose": "REGISTRATION",
        "expiryMinutes": 5
      }
      """
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'
    And match response.otp == 'OTP must contain exactly six numeric digits'

  Scenario: Reject an OTP longer than six digits
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "student@example.test",
        "otp": "1234567",
        "purpose": "REGISTRATION",
        "expiryMinutes": 5
      }
      """
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'
    And match response.otp == 'OTP must contain exactly six numeric digits'

  Scenario: Reject an invalid OTP purpose
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "student@example.test",
        "otp": "483921",
        "purpose": "UNKNOWN",
        "expiryMinutes": 5
      }
      """
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'

  Scenario: Reject expiry below the allowed minimum
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "student@example.test",
        "otp": "483921",
        "purpose": "REGISTRATION",
        "expiryMinutes": 0
      }
      """
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'
    And match response.expiryMinutes == 'Expiry minutes must be at least 1'

  Scenario: Reject expiry above the allowed maximum
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "student@example.test",
        "otp": "483921",
        "purpose": "REGISTRATION",
        "expiryMinutes": 31
      }
      """
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'
    And match response.expiryMinutes == 'Expiry minutes cannot exceed 30'

  
  Scenario: Reject a missing OTP purpose
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "student@example.test",
        "otp": "483921",
        "expiryMinutes": 5
      }
      """
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'
    And match response.purpose == 'Purpose must be REGISTRATION or PASSWORD_RESET'

  Scenario: Reject missing OTP expiry
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "student@example.test",
        "otp": "483921",
        "purpose": "REGISTRATION"
      }
      """
    When method post
    Then status 400
    And match response.status == 'FAILED'
    And match response.message == 'Invalid request'
    And match response.expiryMinutes == 'Expiry minutes is required'
