package com.rental.util;

import java.sql.*;

public class DBConnection {
    private static final String URL =
            System.getenv().getOrDefault("DB_URL", "jdbc:derby://localhost:1527/sayali1");
    private static final String USER =
            System.getenv().getOrDefault("DB_USERNAME", "app");
    private static final String PASSWORD =
            System.getenv("DB_PASSWORD");

    public static Connection getConnection() {
        try {
            if (PASSWORD == null || PASSWORD.isEmpty()) {
                throw new IllegalStateException("DB_PASSWORD environment variable is not set");
            }

            Class.forName("org.apache.derby.jdbc.ClientDriver");
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
