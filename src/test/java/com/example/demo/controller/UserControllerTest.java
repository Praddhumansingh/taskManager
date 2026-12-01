package com.example.demo.controller;

import com.example.demo.dto.User;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.Mockito;
import org.mockito.junit.jupiter.MockitoExtension;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import static org.junit.jupiter.api.Assertions.assertEquals;

@ExtendWith(MockitoExtension.class)
class UserControllerTest {


    @Mock
    private Connection connection;

    @Mock
    private PreparedStatement statement;

    @Test
    void testUser() throws Exception {

        Mockito.when(connection.prepareStatement(Mockito.anyString()))
                .thenReturn(statement);

        Mockito.when(statement.executeUpdate())
                .thenReturn(1);
        // DriverManager → Mock Connection
        try (var driverManager = Mockito.mockStatic(DriverManager.class)) {

            driverManager.when(() -> DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/taskdb",
                            "root",
                            "556655"
                    )
            ).thenReturn(connection);

            UserController controller = new UserController();

            User user = new User();
            user.setName("Rahul");
            user.setEmail("sttu123@gmail.com");
            user.setPassword("12345");

            String result = controller.register(user);

            System.out.println(result);
        }
//    @Test
//    void registerTest() throws Exception {
//
//        User user = new User();
//
//        user.setName("Rahul");
//        user.setEmail("sttu123@gmail.com");
//        user.setPassword("12345");
//
//        UserController userController = new UserController();
//
//        String result = userController.register(user);
//
//        assertEquals("Login", result);
//    }

    }
}
