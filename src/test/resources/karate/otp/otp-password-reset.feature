Feature: Password reset OTP email

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  @otp-success
  Scenario: Successfully send a password reset OTP email
    Given path 'api/email/send-otp'
    And request
      """
      {
        "to": "#(testRecipient)",
        "otp": "483921",
        "purpose": "PASSWORD_RESET",
        "expiryMinutes": 5
      }
      """
    When method post
    Then status 200
    And match response.status == 'SUCCESS'
    And match response.message == 'OTP email sent successfully'
