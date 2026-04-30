package com.placement.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * DBConnection.java
 * -----------------
 * Utility class to get a JDBC connection to the MySQL database.
 * Use DBConnection.getConnection() in every Servlet / DAO class.
 *
 * Project structure tip:
 *   src/main/java/com/placement/util/DBConnection.java
 */
public class DBConnection {

    // ── Change these three values to match your local MySQL setup ──
	private static final String URL = "jdbc:mysql://localhost:3306/campus_placement"
            + "?useSSL=false&serverTimezone=UTC"
            + "&allowPublicKeyRetrieval=true";
    private static final String USER     = "root";       // your MySQL username
    private static final String PASSWORD = "thanu";       // your MySQL password

    // Load the driver once when the class is first used
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL JDBC Driver not found. "
                + "Add mysql-connector-j to your pom.xml", e);
        }
    }

    /**
     * Returns a fresh Connection from DriverManager.
     * Always close it in a finally block or try-with-resources.
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
