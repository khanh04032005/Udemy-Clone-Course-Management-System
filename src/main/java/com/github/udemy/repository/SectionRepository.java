package com.github.udemy.repository;

import com.github.udemy.domain.entity.Section;
import com.github.udemy.domain.entity.SectionId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SectionRepository extends JpaRepository<Section, SectionId> {

    List<Section> findByIdCourseId(Integer courseId);

    List<Section> findByIdCourseIdOrderByIdSectionNo(Integer courseId);
}
