package com.github.udemy.domain.entity;

import jakarta.persistence.Embeddable;
import lombok.Data;

import java.io.Serializable;

@Embeddable
@Data
public class LessonRefId implements Serializable {
    private Integer lessonNo;
    private Integer sectionNo;
    private Integer courseId;
}
