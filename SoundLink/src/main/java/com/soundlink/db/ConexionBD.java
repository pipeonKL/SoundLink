package com.soundlink.db;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class ConexionBD {
    private static String url = "jdbc:postgresql://localhost:5432/soundlink_db";
    private static String user = "postgres";
    private static String password = "postgres";

    static {
        try {
            Class.forName("org.postgresql.Driver");
            Properties props = new Properties();
            File extFile = new File("db.properties");
            if (extFile.exists()) {
                try (FileInputStream fis = new FileInputStream(extFile)) {
                    props.load(fis);
                }
            } else {
                try (InputStream is = ConexionBD.class.getClassLoader().getResourceAsStream("db.properties")) {
                    if (is != null) props.load(is);
                }
            }
            if (props.getProperty("db.url") != null) url = props.getProperty("db.url").trim();
            if (props.getProperty("db.user") != null) user = props.getProperty("db.user").trim();
            if (props.getProperty("db.password") != null) password = props.getProperty("db.password").trim();
        } catch (Exception e) {
            System.err.println("[SoundLink] Advertencia cargando db.properties: " + e.getMessage());
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(url, user, password);
    }

    public static boolean isPostgreSQLDisponible() {
        try (Connection c = getConnection()) {
            return c != null && !c.isClosed();
        } catch (SQLException e) {
            return false;
        }
    }
}
