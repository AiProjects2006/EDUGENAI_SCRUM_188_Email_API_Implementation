
Feature: Password Reset OTP Email Success

  Background:
    * url baseUrl
    * def recipient = karate.properties['testRecipient']

  Scenario: Successfully send password reset OTP
    Given path '/api/email/send-otp'
    And request
      """
      
{
  "to": "#(recipient)",
  "otp": "654321",
  "purpose": "PASSWORD_RESET",
  "expiryMinutes": 5
}

      """
    When method post
    Then status 200
    And match response.status == 'SUCCESS'
    And match response.message == 'OTP email sent successfully'
