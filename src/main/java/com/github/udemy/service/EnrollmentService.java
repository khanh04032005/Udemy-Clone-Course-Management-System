package com.github.udemy.service;

import com.github.udemy.repository.EnrollmentRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class EnrollmentService {

    private final EnrollmentRepository repo;

    public EnrollmentService(EnrollmentRepository repo) {
        this.repo = repo;
    }

    public void createEnrollment(int courseId, int studentId, Double rating, String comment, String date) {
        repo.createEnrollment(courseId, studentId, rating, comment, date);
    }

    public void updateFeedback(int courseId, int studentId, Double rating, String comment) {
        repo.updateEnrollmentFeedback(courseId, studentId, rating, comment);
    }

    public void deleteEnrollment(int courseId, int studentId) {
        repo.deleteEnrollment(courseId, studentId);
    }
}
