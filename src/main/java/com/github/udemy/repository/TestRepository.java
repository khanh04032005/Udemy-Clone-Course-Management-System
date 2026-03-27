package com.github.udemy.repository;

import com.github.udemy.domain.entity.Test;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TestRepository extends JpaRepository<Test, Integer> {

    @Procedure(procedureName = "add_test")
    Integer addTest(
            @Param("CourseId") Integer courseId,
            @Param("Title") String title,
            @Param("Description") String description,
            @Param("TimeLimit") Integer timeLimit,
            @Param("PassScore") Integer passScore,
            @Param("Weight") Double weight
    );

    @Procedure(procedureName = "update_test")
    void updateTest(
            @Param("TestId") Integer testId,
            @Param("CourseId") Integer courseId,
            @Param("Title") String title,
            @Param("Description") String description,
            @Param("TimeLimit") Integer timeLimit,
            @Param("PassScore") Integer passScore,
            @Param("Weight") Double weight
    );

    @Procedure(procedureName = "delete_test")
    void deleteTest(
            @Param("TestId") Integer testId,
            @Param("CourseId") Integer courseId
    );

    @Procedure(procedureName = "add_test_question")
    void addTestQuestion(
            @Param("TestId") Integer testId,
            @Param("CourseId") Integer courseId,
            @Param("QuestionId") Integer questionId,
            @Param("InstructorId") Integer instructorId
    );

    @Procedure(procedureName = "delete_test_question")
    void deleteTestQuestion(
            @Param("TestId") Integer testId,
            @Param("CourseId") Integer courseId,
            @Param("QuestionId") Integer questionId
    );

    @org.springframework.data.jpa.repository.Query(
            value = "SELECT TestId, CourseId, Title, Description, TimeLimit, PassScore, Weight " +
                    "FROM Test WHERE TestId = :testId",
            nativeQuery = true
    )
    Test getTestById(@Param("testId") Integer testId);

    @org.springframework.data.jpa.repository.Query(
            value = "SELECT QuestionId FROM TestQuestion WHERE TestId = :testId",
            nativeQuery = true
    )
    List<Integer> getQuestionIdsByTestId(@Param("testId") Integer testId);

    @org.springframework.data.jpa.repository.Query(
            value = "SELECT TestId, CourseId, Title, Description, TimeLimit, PassScore, Weight " +
                    "FROM Test WHERE CourseId = :courseId",
            nativeQuery = true
    )
    List<Test> getTestsByCourseId(@Param("courseId") Integer courseId);

    List<Test> findByCourseId(Integer courseId);
}
