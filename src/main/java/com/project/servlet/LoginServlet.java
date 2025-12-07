package com.project.servlet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.*;

public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Database connection details
    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:ORCL";
    private static final String DB_USERNAME = "Scott";
    private static final String DB_PASSWORD = "tiger";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username").trim();
        String password = request.getParameter("password").trim();

        if (validateCredentials(username, password)) {
            // Create session and store username
            HttpSession session = request.getSession();
            session.setAttribute("username", username);

         // Redirect to menu page after successful login
            response.sendRedirect("MenuServlet");

        } else {
            // Redirect back to login page with error
            response.sendRedirect("login.jsp?error=Invalid+Credentials");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }

    private boolean validateCredentials(String username, String password) {
        boolean isValid = false;

        // Make sure to trim DB values to handle CHAR/VARCHAR issues
        String query = "SELECT COUNT(*) FROM user1 WHERE TRIM(username) = ? AND TRIM(password) = ?";

        try {
            // Load Oracle JDBC driver first
            Class.forName("oracle.jdbc.driver.OracleDriver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, DB_PASSWORD);
                 PreparedStatement statement = connection.prepareStatement(query)) {

                statement.setString(1, username);
                statement.setString(2, password);

                try (ResultSet resultSet = statement.executeQuery()) {
                    if (resultSet.next() && resultSet.getInt(1) > 0) {
                        isValid = true;
                    }
                }
            }

        } catch (ClassNotFoundException e) {
            System.err.println("Oracle JDBC Driver not found!");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("Database error occurred!");
            e.printStackTrace();
        }

        return isValid;
    }
}
