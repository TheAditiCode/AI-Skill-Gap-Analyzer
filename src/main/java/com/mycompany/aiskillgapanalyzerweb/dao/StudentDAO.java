
package com.mycompany.aiskillgapanalyzerweb.dao;

import com.mycompany.aiskillgapanalyzerweb.model.Student;
import com.mycompany.aiskillgapanalyzerweb.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.springframework.stereotype.Repository;

@Repository
public class StudentDAO {

    public boolean saveStudent(Student student) {

        Transaction transaction = null;

        try (Session session =
                HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.save(student);

            transaction.commit();

            return true;

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();
            return false;
            
        }
    }
    
public Student loginStudent(String email, String passwordHash) {

    try (Session session =
            HibernateUtil.getSessionFactory().openSession()) {

        String hql = "FROM Student WHERE email = :email "
                   + "AND passwordHash = :passwordHash";

        return session.createQuery(hql, Student.class)
                .setParameter("email", email)
                .setParameter("passwordHash", passwordHash)
                .uniqueResult();

    } catch (Exception e) {
        e.printStackTrace();
        return null;
    }
}
}
