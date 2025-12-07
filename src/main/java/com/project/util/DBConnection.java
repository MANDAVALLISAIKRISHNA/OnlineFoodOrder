/*package com.project.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static Connection connection = null;
    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:XE"; // Replace XE with your SID
    private static final String DB_USER = "your_username"; // Your Oracle username
    private static final String DB_PASSWORD = "your_password"; // Your Oracle password

    public static Connection getConnection() throws SQLException {
        if (connection == null || connection.isClosed()) {
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                connection = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            } catch (ClassNotFoundException e) {
                e.printStackTrace();
            }
        }
        return connection;
    }

    public static void closeConnection() {
        try { if (connection != null && !connection.isClosed()) connection.close(); } 
        catch (SQLException e) { e.printStackTrace(); }
    }
}*/
