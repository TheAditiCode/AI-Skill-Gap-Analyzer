
package com.mycompany.aiskillgapanalyzerweb.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            String dbType = System.getenv("DB_TYPE");

            if ("tidb".equalsIgnoreCase(dbType)) {

                String url = System.getenv("DB_URL");
                String username = System.getenv("DB_USERNAME");
                String password = System.getenv("DB_PASSWORD");

                con = DriverManager.getConnection(url, username, password);

            } else {

                con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ai_skill_gap_analyzer",
                    "root",
                    ""
                );
            }

            System.out.println("Database Connected Successfully!");

        } catch (Exception e) {
            System.out.println("Database Connection Failed!");
            e.printStackTrace();
        }

        return con;
    }
}
