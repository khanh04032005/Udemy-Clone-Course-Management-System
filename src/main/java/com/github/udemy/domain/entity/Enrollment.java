package com.github.udemy.domain.entity;

import jakarta.persistence.*;
import lombok.Data;

import java.time.LocalDate;

@Entity
@Data
@Table(name = "Enrollment")
public class Enrollment {
    @EmbeddedId
    private EnrollmentId id;

    private Double rating;

    private String comment;

    @Column(nullable = false)
    private LocalDate date;

    @ManyToOne
    @MapsId("studentId")
    @JoinColumn(name = "studentId")
    private Student student;

    @ManyToOne
    @MapsId("courseId")
    @JoinColumn(name = "courseId")
    private Course course;
}
