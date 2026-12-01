package com.example.demo.controller;

import com.example.demo.dto.Login;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import java.sql.*;

@Controller
public class LoginController {

    @GetMapping("/")
    public String loginPage() {
        return "Login";
    }

    @PostMapping("/Login")
    public String login(
            @ModelAttribute Login login,
            Model model) throws Exception {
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
        if (rs.next()) { //yahan ho raha hai"SELECT * FROM users WHERE name = ? AND password = ?"; ye query naam aur password to laayegi aur saath  mai email "*" ki wajha sai
            System.out.println("Login successful");// ye poori row utha kar k "rs." mai store kar dega
            String email = rs.getString("email");//fir hum "rs." sai email naam ka column le lenge aur

            model.addAttribute("email", email); //model object mai store ho jaayegi
//            return "redirect:/index?email=" + email;

               return "index";
        }

        System.out.println("Invalid username or password");
        model.addAttribute("usernameError", "Incorrect username");
        model.addAttribute("passwordError", "Incorrect password");
        return "Login";
    }
}