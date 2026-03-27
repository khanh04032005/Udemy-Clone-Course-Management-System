package com.github.udemy.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
@Transactional
public class StudentRepository {

    @PersistenceContext
    private EntityManager em;

    @SuppressWarnings("unchecked")
    public List<Object[]> getMyCourses(int studentId) {
        return em.createNativeQuery(
                "EXEC get_student_courses :studentId")
                .setParameter("studentId", studentId)
                .getResultList();
    }

    @SuppressWarnings("unchecked")
    public List<Object[]> getCertificates(int studentId) {
        return em.createNativeQuery(
                "EXEC get_student_certificates :studentId")
                .setParameter("studentId", studentId)
                .getResultList();
    }

    @SuppressWarnings("unchecked")
    public List<Object[]> getAvailableCourses(int studentId) {
        return em.createNativeQuery(
                "EXEC get_available_courses_for_student :studentId")
                .setParameter("studentId", studentId)
                .getResultList();
    }
}
