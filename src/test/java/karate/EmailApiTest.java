package karate;

import com.intuit.karate.junit5.Karate;

class EmailApiTest {

    @Karate.Test
    Karate testEmailValidation() {
        return Karate.run(
                "classpath:karate/email/email-validation.feature",
                "classpath:karate/otp/otp-validation.feature"
        );
    }
}