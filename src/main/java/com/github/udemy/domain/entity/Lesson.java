package com.github.udemy.domain.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
@Table(name = "Lesson")
public class Lesson {
    @EmbeddedId
    private LessonId id;

    @Column(nullable = false)
    private String title;

    @ManyToOne
    @MapsId("section")
    @JoinColumns({
            @JoinColumn(name = "sectionNo", referencedColumnName = "sectionNo"),
            @JoinColumn(name = "courseId", referencedColumnName = "courseId")
    })
    private Section section;
}
