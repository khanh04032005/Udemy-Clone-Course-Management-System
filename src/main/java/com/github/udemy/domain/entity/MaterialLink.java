package com.github.udemy.domain.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
@Table(name = "MaterialLink")
public class MaterialLink {

    @EmbeddedId
    private MaterialLinkId id;

    @Column(nullable = false)
    private String title;

    @MapsId("lessonComposite")
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
            @JoinColumn(name = "lessonNo", referencedColumnName = "lessonNo"),
            @JoinColumn(name = "sectionNo", referencedColumnName = "sectionNo"),
            @JoinColumn(name = "courseId", referencedColumnName = "courseId")
    })
    private Lesson lesson;
}
