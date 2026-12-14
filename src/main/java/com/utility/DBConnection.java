
package com.utility;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
            "jdbc:mysql://localhost:3306/foods";

    private static final String USERNAME = "root";

    private static final String PASSWORD =
            System.getenv("TASTUP_DB_PASSWORD");

    public static Connection getConnection() {

        try {
            if (PASSWORD == null || PASSWORD.isBlank()) {
                throw new IllegalStateException(
                    "Database password is not configured."
                );
            }

            Class.forName("com.mysql.cj.jdbc.Driver");

            return DriverManager.getConnection(
                URL, USERNAME, PASSWORD
            );

        } catch (ClassNotFoundException | SQLException e) {
            throw new IllegalStateException(
                "Database connection failed.", e
            );
        }
    }
}

