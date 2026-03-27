package com.github.udemy.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Repository;

@Repository
@Transactional
public class EnrollmentRepository {

    @PersistenceContext
    private EntityManager em;

    public void createEnrollment(int courseId, int studentId, Double rating, String comment, String date) {

        em.createNativeQuery(
                "EXEC create_enrollment :courseId, :studentId, :rating, :comment, :date")
                .setParameter("courseId", courseId)
                .setParameter("studentId", studentId)
                .setParameter("rating", rating)
                .setParameter("comment", comment)
                .setParameter("date", date)
                .executeUpdate();
    }

    public void updateEnrollmentFeedback(int courseId, int studentId, Double rating, String comment) {

        em.createNativeQuery(
                "EXEC update_enrollment_feedback :courseId, :studentId, :rating, :comment")
                .setParameter("courseId", courseId)
                .setParameter("studentId", studentId)
                .setParameter("rating", rating)
                .setParameter("comment", comment)
                .executeUpdate();
    }

    public void deleteEnrollment(int courseId, int studentId) {

        em.createNativeQuery(
                "EXEC delete_enrollment :courseId, :studentId")
                .setParameter("courseId", courseId)
                .setParameter("studentId", studentId)
                .executeUpdate();
    }
}
