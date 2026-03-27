package com.github.udemy.repository;

import com.github.udemy.domain.entity.Enrollment;
import com.github.udemy.domain.entity.EnrollmentId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface JpaEnrollmentRepository extends JpaRepository<Enrollment, EnrollmentId> {

    int countByIdCourseId(Integer courseId);

    List<Enrollment> findByIdStudentId(Integer studentId);
}
