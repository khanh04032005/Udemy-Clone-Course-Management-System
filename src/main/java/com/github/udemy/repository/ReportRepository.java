package com.github.udemy.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
@Transactional
public class ReportRepository {

    @PersistenceContext
    private EntityManager em;

    @SuppressWarnings("unchecked")
    public List<Object[]> getCourseRatingSummary(double minRating, int minEnrollments) {
        return em.createNativeQuery(
                "EXEC course_rating_summary :minRating, :minEnrollments")
                .setParameter("minRating", minRating)
                .setParameter("minEnrollments", minEnrollments)
                .getResultList();
    }
}
