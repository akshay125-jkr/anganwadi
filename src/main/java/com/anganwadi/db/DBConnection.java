package com.anganwadi.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * JDBC utility class reading database credentials from environment variables
 * (DB_URL, DB_USER, DB_PASSWORD) so no secrets are hardcoded in source control.
 */
public class DBConnection {

    private static final String DEFAULT_URL =
            "jdbc:mysql://localhost:3306/anganwadi_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC&connectTimeout=3000";

    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        String url = getEnvOrDefault("DB_URL", DEFAULT_URL);
        String user = getEnvOrDefault("DB_USER", "root");
        String password = getEnvOrDefault("DB_PASSWORD", "");

        if (url.startsWith("jdbc:postgresql:")) {
            Class.forName("org.postgresql.Driver");
        } else {
            Class.forName("com.mysql.cj.jdbc.Driver");
        }

        DriverManager.setLoginTimeout(4);
        return DriverManager.getConnection(url, user, password);
    }

    public static boolean isPostgres() {
        String url = getEnvOrDefault("DB_URL", DEFAULT_URL);
        return url.startsWith("jdbc:postgresql:");
    }

    private static String getEnvOrDefault(String key, String fallback) {
        String value = System.getenv(key);
        return (value != null && !value.trim().isEmpty()) ? value.trim() : fallback;
    }
}
