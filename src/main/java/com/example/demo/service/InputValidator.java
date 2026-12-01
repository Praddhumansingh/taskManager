package com.example.demo.service;

public class InputValidator {

    // 1. Name validation business method
    public boolean isValidName(String name) {
        if (name == null || name.isEmpty()) {
            return false;
        }
        return name.length() >= 3 && name.length() <= 50;
    }

    // 2. Mobile validation business method
    public boolean isValidMobile(String mobile) {
        if (mobile == null || mobile.isEmpty()) {
            return false;
        }
        return mobile.matches("[6-9][0-9]{9}");
    }

    // 3. Email validation business method
    public boolean isValidEmail(String email) {
        if (email == null || email.isEmpty()) {
            return false;
        }
        return email.contains("@") && email.contains(".");
    }
}
