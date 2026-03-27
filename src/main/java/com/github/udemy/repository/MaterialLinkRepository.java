package com.github.udemy.repository;

import com.github.udemy.domain.entity.MaterialLink;
import com.github.udemy.domain.entity.MaterialLinkId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface MaterialLinkRepository extends JpaRepository<MaterialLink, MaterialLinkId> {

    @Query("SELECT m FROM MaterialLink m WHERE m.id.lessonComposite.courseId = :courseId AND m.id.lessonComposite.sectionNo = :sectionNo AND m.id.lessonComposite.lessonNo = :lessonNo")
    List<MaterialLink> findByLessonComposite(@Param("courseId") Integer courseId,
                                             @Param("sectionNo") Integer sectionNo,
                                             @Param("lessonNo") Integer lessonNo);
}
