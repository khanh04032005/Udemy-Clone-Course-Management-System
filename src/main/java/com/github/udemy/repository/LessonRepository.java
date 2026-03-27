package com.github.udemy.repository;

import com.github.udemy.domain.entity.Lesson;
import com.github.udemy.domain.entity.LessonId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface LessonRepository extends JpaRepository<Lesson, LessonId> {

    List<Lesson> findByIdCourseIdAndIdSectionNo(Integer courseId, Integer sectionNo);

    List<Lesson> findByIdCourseIdAndIdSectionNoOrderByIdLessonNo(
            Integer courseId,
            Integer sectionNo
    );
}
