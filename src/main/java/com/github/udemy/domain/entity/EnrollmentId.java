package com.github.udemy.domain.entity;

import jakarta.persistence.Embeddable;
import lombok.Data;

import java.io.Serializable;

@Data
@Embeddable
public class EnrollmentId implements Serializable {
    private Integer courseId;
    private Integer studentId;
}
