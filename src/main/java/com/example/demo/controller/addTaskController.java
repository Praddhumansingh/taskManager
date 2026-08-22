package com.example.demo.controller;

import com.example.demo.model.Task;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@Controller
public class addTaskController {

    @GetMapping("/addTasks")
    public String addTaskPage() {
        return "addTasks";
    }

    @PostMapping("/saveTask")
    public String addTask(@ModelAttribute Task task) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/taskdb","root","556655");
        String query = "INSERT INTO tasks (title, description, status, email) VALUES (?, ?, ?, ?)";
      //  String query = "INSERT INTO tasks (title, description, status) VALUES (?, ?, ?)";
        PreparedStatement ps = connection.prepareStatement(query);
        String email = "";
        ps.setString(1, task.getTitle());
        ps.setString(2, task.getDescription());
        ps.setString(3, task.getStatus());
      
        ps.setString(4, email);
        int update = ps.executeUpdate();

        if (update == 1) {
            System.out.println("Task successfully added");
        }

        connection.close();

        return "/index";
    }
}
