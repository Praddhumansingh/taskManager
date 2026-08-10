package com.example.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class viewTasksController {
    // View Task Page
    @GetMapping("/viewTasks")
    public String viewTasks() {
        return "viewTasks";
    }
}
