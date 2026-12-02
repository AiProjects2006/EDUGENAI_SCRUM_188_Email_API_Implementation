Feature: Registration OTP email

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  @otp-success
  Scenario: Successfully send a registration OTP email
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "#(testRecipient)",
        "otp": "483921",
        "purpose": "REGISTRATION",
        "expiryMinutes": 5
      }
      """
    When method post
    Then status 200
    And match response.status == 'SUCCESS'
    And match response.message == 'OTP email sent successfully'
