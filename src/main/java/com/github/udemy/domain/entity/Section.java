package com.github.udemy.domain.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
@Table(name = "Section")
public class Section {
    @EmbeddedId
    private SectionId id;

    @Column(nullable = false)
    private String title;

    @ManyToOne
    @MapsId("courseId")
    @JoinColumn(name = "courseId")
    private Course course;
}
