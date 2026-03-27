package com.github.udemy.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.github.udemy.domain.dto.CertificateResponse;
import com.github.udemy.domain.dto.CourseResponse;
import com.github.udemy.domain.dto.StudentCourseResponse;
import com.github.udemy.repository.StudentRepository;

@Service
public class StudentService {

    private final StudentRepository repo;

    public StudentService(StudentRepository repo) {
        this.repo = repo;
    }

    public List<StudentCourseResponse> getMyCourses(int studentId) {

        List<Object[]> rows = repo.getMyCourses(studentId);

        List<StudentCourseResponse> result = new ArrayList<>();

        for (Object[] row : rows) {
            result.add(new StudentCourseResponse(
                    (int) row[0], // courseId
                    (String) row[1], // title
                    (String) row[2], // instructorName
                    (String) row[3], // forumName
                    ((Integer) row[4]) == 1, // hasCert
                    row[5] != null ? ((Number) row[5]).doubleValue() : null, // rating
                    (String) row[6], // comment
                    row[7].toString() // date
            ));
        }

        return result;
    }

    public List<CertificateResponse> getCertificates(int studentId) {

        List<Object[]> rows = repo.getCertificates(studentId);

        List<CertificateResponse> result = new ArrayList<>();

        for (Object[] row : rows) {
            result.add(new CertificateResponse(
                    (int) row[0],
                    (int) row[1],
                    (String) row[2],
                    (String) row[3],
                    row[4].toString()));
        }

        return result;
    }

    public List<CourseResponse> getCourses(int studentId) {

        List<Object[]> rows = repo.getAvailableCourses(studentId);

        List<CourseResponse> result = new ArrayList<>();

        for (Object[] r : rows) {
            result.add(new CourseResponse(
                    (int) r[0], // CourseId
                    (String) r[1], // Title
                    (String) r[2], // Description
                    r[3].toString(), // PublishedDate
                    (int) r[4], // InstructorId
                    (String) r[5], // InstructorName
                    ((int) r[6]) == 1, // IsEnrolled
                    ((int) r[7]) == 1 // HasCertificate
            ));
        }

        return result;
    }
}
