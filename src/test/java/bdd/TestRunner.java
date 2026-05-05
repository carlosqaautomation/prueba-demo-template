package bdd;

import com.intuit.karate.junit5.Karate;

public class TestRunner {

    @Karate.Test
    Karate testLogin() {
        return Karate.run("loginAuth").relativeTo(getClass());
    }

    @Karate.Test
    Karate testRegister() {
        return Karate.run("registerAuth").relativeTo(getClass());
    }

    @Karate.Test
    Karate testProduct() {
        return Karate.run("product/addProduct").relativeTo(getClass());
    }

    @Karate.Test
    Karate testStore() {
        return Karate.run("product/store").relativeTo(getClass());
    }

    @Karate.Test
    Karate testPet() {
        return Karate.run("pet/pet").relativeTo(getClass());
    }

    @Karate.Test
    Karate testStoreModule() {
        return Karate.run("store/store").relativeTo(getClass());
    }

    @Karate.Test
    Karate testUser() {
        return Karate.run("user/user").relativeTo(getClass());
    }
}
