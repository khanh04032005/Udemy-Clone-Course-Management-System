package com.github.udemy.domain.entity;

import jakarta.persistence.Embeddable;
import lombok.Data;

import java.io.Serializable;

@Embeddable
@Data
public class MaterialLinkId implements Serializable {
    private LessonId lessonComposite;
    private String materialLink;
}
