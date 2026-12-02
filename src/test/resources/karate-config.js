function fn() {
    var config = {
        baseUrl: karate.properties['baseUrl'] || 'http://localhost:8086',
        testRecipient: karate.properties['testRecipient'] || 'karate-recipient@example.test'
    };

    karate.configure('connectTimeout', 5000);
    karate.configure('readTimeout', 10000);

    return config;
}