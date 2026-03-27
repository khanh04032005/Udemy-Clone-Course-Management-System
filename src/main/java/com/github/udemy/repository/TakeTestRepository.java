package com.github.udemy.repository;

import com.github.udemy.domain.entity.TakeTest;
import com.github.udemy.domain.entity.TakeTestKey;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TakeTestRepository extends JpaRepository<TakeTest, TakeTestKey> {

    @Query("SELECT t FROM TakeTest t " +
            "WHERE t.id.studentId = :studentId " +
            "AND (:courseId IS NULL OR t.id.courseId = :courseId)")
    List<TakeTest> getTakeTestsByStudent(@Param("studentId") Integer studentId,
                                         @Param("courseId") Integer courseId);

    @Query("SELECT t FROM TakeTest t WHERE t.id.testId = :testId")
    List<TakeTest> getTakeTestsByTest(@Param("testId") Integer testId);

    @Query("SELECT t.grade FROM TakeTest t WHERE t.id.testId = :testId AND t.id.studentId = :studentId")
    Double findGradeByTestAndStudent(@Param("testId") Integer testId,
                                     @Param("studentId") Integer studentId);

    @Query("SELECT t.grade FROM TakeTest t WHERE t.id.testId = :testId AND t.id.studentId = :studentId AND t.id.courseId = :courseId")
    Double findGradeByTestStudentAndCourse(@Param("testId") Integer testId,
                                           @Param("studentId") Integer studentId,
                                           @Param("courseId") Integer courseId);
}
