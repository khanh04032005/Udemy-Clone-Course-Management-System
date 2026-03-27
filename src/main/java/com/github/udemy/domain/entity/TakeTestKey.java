package com.github.udemy.domain.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Embeddable
public class TakeTestKey implements Serializable {
    @Column(name = "StudentId")
    private Integer studentId;

    @Column(name = "TestId")
    private Integer testId;

    @Column(name = "CourseId")
    private Integer courseId;
}
