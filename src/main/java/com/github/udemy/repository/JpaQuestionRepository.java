package com.github.udemy.repository;

import com.github.udemy.domain.entity.Question;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface JpaQuestionRepository extends JpaRepository<Question, Integer> {
    List<Question> findByInstructorId(Integer instructorId);
    List<Question> findByCourseId(Integer courseId);
    Optional<Question> findByQuestionId(Integer questionId);
}
