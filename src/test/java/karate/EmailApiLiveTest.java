package karate;

import com.intuit.karate.junit5.Karate;

class EmailApiLiveTest {

    @Karate.Test
    Karate testEmailApiLive() {
        return Karate.run(
            "classpath:karate/email/email-success.feature",
            "classpath:karate/otp/otp-registration-success.feature",
            "classpath:karate/otp/otp-password-reset-success.feature"
        );
    }
}
