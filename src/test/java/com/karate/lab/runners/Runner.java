package com.karate.lab.runners;

import com.intuit.karate.junit5.Karate;

class Runner {

    @Karate.Test
    Karate testAll() {
        return Karate.run("classpath:features")
                .reportDir("target/karate-reports");
    }
}
