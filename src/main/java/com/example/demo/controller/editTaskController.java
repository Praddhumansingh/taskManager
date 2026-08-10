package com.example.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class editTaskController {

    @GetMapping("/editTask")
    public String editTask() {
        return "editTask";
    }

}
