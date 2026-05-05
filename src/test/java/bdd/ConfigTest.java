package bdd;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class ConfigTest {

    @Test
    void testParallelProduct() {
        Results results = Runner.path("classpath:bdd/product")
                .parallel(2);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

    @Test
    void testParallelPet() {
        Results results = Runner.path("classpath:bdd/pet")
                .parallel(2);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

    @Test
    void testParallelStore() {
        Results results = Runner.path("classpath:bdd/store")
                .parallel(2);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

    @Test
    void testParallelUser() {
        Results results = Runner.path("classpath:bdd/user")
                .parallel(2);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

    @Test
    void testParallelAuth() {
        Results results = Runner.path("classpath:bdd/auth")
                .parallel(2);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

    @Test
    void testParallelAll() {
        Results results = Runner.path("classpath:bdd")
                .parallel(4);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}
