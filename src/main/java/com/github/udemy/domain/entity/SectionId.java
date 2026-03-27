package com.github.udemy.domain.entity;

import jakarta.persistence.Embeddable;
import lombok.Data;

import java.io.Serializable;

@Data
@Embeddable
public class SectionId implements Serializable {
    private Integer sectionNo;
    private Integer courseId;
}
