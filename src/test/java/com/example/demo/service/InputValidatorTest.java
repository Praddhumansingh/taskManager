package com.example.demo.service;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class InputValidatorTest {
    @Test
    void invalidEmailTest() {
        InputValidator inputValidator = new InputValidator();
        String email = "";
        boolean result = inputValidator.isValidEmail(email);
        assertFalse(result);
    }
    @Test
    void invalidEmailTest2() {
        InputValidator inputValidator = new InputValidator();
        String email = "rahulgmail.com";
        boolean result = inputValidator.isValidEmail(email);
        assertFalse(result);
    }
    @Test
    void invalidEmailTest3() {
        InputValidator inputValidator = new InputValidator();
        String email = "rahulgmail@com";
        boolean result = inputValidator.isValidEmail(email);
        assertFalse(result);
    }
    @Test
    void invalidEmailTest4() {
        InputValidator inputValidator = new InputValidator();
        String email = "rahul@gmail.com";
        boolean result = inputValidator.isValidEmail(email);
        assertTrue(result);
    }
    @Test
    void invalidEmailTest5() {
        InputValidator inputValidator = new InputValidator();
        String email = "rahul12@gmail.com";
        boolean result = inputValidator.isValidEmail(email);
        assertTrue(result);
    }
    @Test
    void invalidEmailTest6() {
        InputValidator inputValidator = new InputValidator();
        String email = "1.com";
        boolean result = inputValidator.isValidEmail(email);
        assertFalse(result);
    }
//    @Test
//    void invalidEmailTest7() {
//        InputValidator inputValidator = new InputValidator();
//        String email = "1@gmail.com";
//        boolean result = inputValidator.isValidEmail(email);
//        assertFalse(result);
//    }
    @Test
    void invalidEmailTest8() {
        InputValidator inputValidator = new InputValidator();
        String email = "a1@gmail.com";
        boolean result = inputValidator.isValidEmail(email);
        assertTrue(result);
    }
    @Test
    void invalidEmailTest9() {
        InputValidator inputValidator = new InputValidator();
        String email = "a1@gmail.in";
        boolean result = inputValidator.isValidEmail(email);
        assertTrue(result);
    }

    @Test
    void invalidNameTest() {
        InputValidator inputValidator = new InputValidator();
        String name = "Rahul";
        boolean result = inputValidator.isValidName(name);
        assertTrue(result);
    }

//    @Test
//    void invalidNameTest2() {
//        InputValidator inputValidator = new InputValidator();
//        String name = "111";
//        boolean result = inputValidator.isValidName(name);
//        assertFalse(result);
//    }

}