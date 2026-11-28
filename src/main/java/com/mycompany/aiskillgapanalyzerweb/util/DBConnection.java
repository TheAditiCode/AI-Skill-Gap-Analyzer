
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

                // Online database: TiDB on Render
                String url = System.getenv("DB_URL");
                String username = System.getenv("DB_USERNAME");
                String password = System.getenv("DB_PASSWORD");

                con = DriverManager.getConnection(
                    url, username, password
                );

                System.out.println("Connected to TiDB Cloud!");

            } else {

                // Local database: XAMPP MySQL
                String url =
                    "jdbc:mysql://localhost:3306/ai_skill_gap_analyzer"
                    + "?useSSL=false&allowPublicKeyRetrieval=true"
                    + "&serverTimezone=UTC";

                con = DriverManager.getConnection(
                    url,
                    "root",
                    ""
                );

                System.out.println("Connected to XAMPP MySQL!");
            }

        } catch (Exception e) {

            System.out.println("Database Connection Failed!");
            e.printStackTrace();
        }

        return con;
    }
}
