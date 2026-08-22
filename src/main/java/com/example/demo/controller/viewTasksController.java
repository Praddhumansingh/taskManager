package com.example.demo.controller;
import com.example.demo.dto.Task;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
@Controller
public class viewTasksController {
    @GetMapping("/viewTasks/{email}")
    public static String viewTasks(@PathVariable String email, Model model) throws Exception {
//    public static String viewTasks(String email) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection connection = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/taskdb",
                "root",
                "556655"
        );
        String query = "SELECT * FROM tasks where email=?";
        PreparedStatement ps = connection.prepareStatement(query);
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();
        List<Task> l = new ArrayList<>();
        while (rs.next()) {
            Task t = new Task();
            t.setId(rs.getInt("id"));
            t.setTitle(rs.getString("title"));
            t.setDescription(rs.getString("description"));
            t.setStatus(rs.getString("status"));

            l.add(t);

            System.out.println("ID = " + rs.getInt("id"));
            System.out.println("Title = " + rs.getString("title"));
            System.out.println("Description = " + rs.getString("description"));
            System.out.println("Status = " + rs.getString("status"));
        }

            model.addAttribute("taskList", l);

        return "/viewTasks";
    }
}