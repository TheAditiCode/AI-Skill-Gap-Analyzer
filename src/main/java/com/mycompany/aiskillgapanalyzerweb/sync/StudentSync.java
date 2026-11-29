
package com.mycompany.aiskillgapanalyzerweb.sync;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

public class StudentSync {

    private static final String LOCAL_URL =
        "jdbc:mysql://localhost:3306/ai_skill_gap_analyzer";

    private static final String LOCAL_USER = "root";
    private static final String LOCAL_PASSWORD = "";

    public static void main(String[] args) {

        ScheduledExecutorService scheduler =
            Executors.newSingleThreadScheduledExecutor();

        System.out.println("Student Synchronization Started!");

        scheduler.scheduleWithFixedDelay(() -> {
            try {
                syncStudents();
            } catch (Exception e) {
                System.out.println("Synchronization failed!");
                e.printStackTrace();
            }
        }, 0, 60, TimeUnit.SECONDS);
    }

    private static void syncStudents() throws SQLException {

        String tidbUrl = System.getenv("TIDB_URL");
        String tidbUser = System.getenv("TIDB_USERNAME");
        String tidbPassword = System.getenv("TIDB_PASSWORD");

        String trustStore = System.getenv("TIDB_TRUSTSTORE");
        String trustPassword =
            System.getenv("TIDB_TRUSTSTORE_PASSWORD");

        if (tidbUrl == null || tidbUser == null
                || tidbPassword == null
                || trustStore == null || trustPassword == null) {

            throw new IllegalStateException(
                "TiDB connection or truststore environment variables are missing."
            );
        }

        // Configure secure TiDB certificate verification
        System.setProperty(
            "javax.net.ssl.trustStore", trustStore
        );

        System.setProperty(
            "javax.net.ssl.trustStorePassword", trustPassword
        );

        System.setProperty(
            "javax.net.ssl.trustStoreType", "JKS"
        );

        String selectSQL =
            "SELECT student_name, email, career_goal, password_hash "
            + "FROM students";

        String insertSQL =
            "INSERT INTO students "
            + "(student_name, email, career_goal, password_hash) "
            + "VALUES (?, ?, ?, ?) "
            + "ON DUPLICATE KEY UPDATE "
            + "student_name = VALUES(student_name), "
            + "career_goal = VALUES(career_goal), "
            + "password_hash = VALUES(password_hash)";

        int count = 0;

        try (
            Connection online = DriverManager.getConnection(
                tidbUrl, tidbUser, tidbPassword
            );

            Connection local = DriverManager.getConnection(
                LOCAL_URL, LOCAL_USER, LOCAL_PASSWORD
            )
        ) {

            local.setAutoCommit(false);

            try (
                PreparedStatement read =
                    online.prepareStatement(selectSQL);

                ResultSet rs = read.executeQuery();

                PreparedStatement write =
                    local.prepareStatement(insertSQL)
            ) {

                while (rs.next()) {

                    write.setString(
                        1, rs.getString("student_name")
                    );

                    write.setString(
                        2, rs.getString("email")
                    );

                    write.setString(
                        3, rs.getString("career_goal")
                    );

                    write.setString(
                        4, rs.getString("password_hash")
                    );

                    write.addBatch();
                    count++;
                }

                write.executeBatch();
                local.commit();

                System.out.println(
                    "Synchronization successful! "
                    + "Students checked: " + count
                );

            } catch (SQLException e) {

                local.rollback();
                throw e;
            }

        }
    }
}
