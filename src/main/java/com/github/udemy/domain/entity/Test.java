package com.github.udemy.domain.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
@Table(name = "Test")
public class Test {
    @Id
    @Column(name = "TestId")
    private Integer testId;

    @Column(name = "CourseId")
    private Integer courseId;

    @Column(name = "Title")
    private String title;

    @Column(name = "Description")
    private String description;

    @Column(name = "TimeLimit")
    private Integer timeLimit;

    @Column(name = "PassScore")
    private Integer passScore;

    @Column(name = "Weight")
    private Double weight;
}
