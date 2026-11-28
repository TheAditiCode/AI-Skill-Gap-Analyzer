
package com.mycompany.aiskillgapanalyzerweb.util;

import com.mycompany.aiskillgapanalyzerweb.model.Student;
import com.mycompany.aiskillgapanalyzerweb.model.Skill;
import com.mycompany.aiskillgapanalyzerweb.model.StudentSkill;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

public class HibernateUtil {

    private static final SessionFactory sessionFactory =
            buildSessionFactory();

    private static SessionFactory buildSessionFactory() {
        try {

            Configuration configuration = new Configuration();

            configuration.setProperty(
                    "hibernate.connection.driver_class",
                    "com.mysql.cj.jdbc.Driver");

            String dbType = System.getenv("DB_TYPE");

            if ("tidb".equalsIgnoreCase(dbType)) {

                configuration.setProperty(
                        "hibernate.connection.url",
                        System.getenv("DB_URL"));

                configuration.setProperty(
                        "hibernate.connection.username",
                        System.getenv("DB_USERNAME"));

                configuration.setProperty(
                        "hibernate.connection.password",
                        System.getenv("DB_PASSWORD"));

            } else {

                configuration.setProperty(
                        "hibernate.connection.url",
                        "jdbc:mysql://localhost:3306/ai_skill_gap_analyzer");

                configuration.setProperty(
                        "hibernate.connection.username", "root");

                configuration.setProperty(
                        "hibernate.connection.password", "");
            }

            configuration.setProperty(
                    "hibernate.dialect",
                    "org.hibernate.dialect.MySQL8Dialect");

            configuration.setProperty(
                    "hibernate.show_sql", "true");

            configuration.setProperty(
                    "hibernate.format_sql", "true");

            configuration.setProperty(
                    "hibernate.hbm2ddl.auto", "validate");

            configuration.addAnnotatedClass(Student.class);
            configuration.addAnnotatedClass(Skill.class);
            configuration.addAnnotatedClass(StudentSkill.class);

            return configuration.buildSessionFactory();

        } catch (Throwable e) {
            System.out.println("Hibernate Configuration Failed!");
            e.printStackTrace();
            throw new ExceptionInInitializerError(e);
        }
    }

    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }

    public static void shutdown() {
        getSessionFactory().close();
    }
}
