package com.example.demo.controller;

import com.example.demo.model.Task;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@Controller
public class addTaskController {

    @GetMapping("/addTasks/{email}")
//    @GetMapping("/addTasks/{aman}")
//
//    public String addTaskPage(@PathVariable String aman, Model model) {
//        model.addAttribute("aman", aman);
//        return "addTasks";
//    }
    public String addTaskPage(@PathVariable String email, Model model) {
        model.addAttribute("email", email);
        return "addTasks";
    }

    @PostMapping("/saveTask/{email}")
    public String addTask(@PathVariable String email,@ModelAttribute Task task, Model model) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/taskdb","root","556655");
        String query = "INSERT INTO tasks (title, description, status, email) VALUES (?, ?, ?, ?)";
       // String query = "INSERT INTO tasks (title, description, status, aman) VALUES (?, ?, ?, ?)";
        PreparedStatement ps = connection.prepareStatement(query);
        ps.setString(1, task.getTitle());
        ps.setString(2, task.getDescription());
        ps.setString(3, task.getStatus());
        ps.setString(4, email);//(4,aman)
        model.addAttribute("email", email);//("email",aman)

        int update = ps.executeUpdate();

        if (update == 1) {
            System.out.println("Task successfully added");
        }

        connection.close();

        return "/index";
    }
}
