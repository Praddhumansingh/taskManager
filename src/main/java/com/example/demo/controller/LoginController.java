package com.example.demo.controller;

import com.example.demo.dto.Login;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@Controller
public class LoginController {

    @GetMapping("/")
    public String loginPage() {
        return "Login";
    }

    @PostMapping("/Login")
    public String login(@ModelAttribute Login login) throws Exception {

        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection connection = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/taskdb",
                "root",
                "556655"
        );

        String query = "SELECT * FROM users WHERE name = ? AND password = ?";

        PreparedStatement ps = connection.prepareStatement(query);

        ps.setString(1, login.getUsername());
        ps.setString(2, login.getPassword());

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            System.out.println("Login successful");


            return "index";
        }

        System.out.println("Invalid username or password");


        return "Login";
    }
}