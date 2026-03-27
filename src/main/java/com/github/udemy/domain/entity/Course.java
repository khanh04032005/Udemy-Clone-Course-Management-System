package com.github.udemy.domain.entity;

import jakarta.persistence.*;
import lombok.Data;

import java.time.LocalDate;
import java.util.List;

@Entity
@Data
@Table(name = "Course")
public class Course {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "CourseId")
    private Integer courseId;

    @Column(name = "Title")
    private String title;

    @Column(name = "PublishedDate")
    private LocalDate publishedDate;

    @Column(name = "Description")
    private String description;

    @Column(name = "InstructorId")
    private Integer instructorId;

    @ManyToOne
    @JoinColumn(name = "instructorId", nullable = false)
    private Instructor instructor;

    @OneToOne(mappedBy = "course", fetch = FetchType.LAZY)
    private Forum forum;

    @OneToMany(mappedBy = "course")
    private List<Question> questions;
}
