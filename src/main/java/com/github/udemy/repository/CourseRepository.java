package com.github.udemy.repository;

import com.github.udemy.domain.entity.Course;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CourseRepository extends JpaRepository<Course, Integer> {

    List<Course> findByInstructorId(Integer instructorId);

    @Query("""
        SELECT c
        FROM Course c
        JOIN Enrollment e ON c.courseId = e.id.courseId
        WHERE e.student.Id = :studentId
    """)
    List<Course> findByStudentId(@Param("studentId") Integer studentId);
}
