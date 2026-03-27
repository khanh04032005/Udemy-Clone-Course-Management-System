package com.github.udemy.domain.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
@Table(name = "Forum")
public class Forum {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "ForumId")
    private Integer forumId;

    @Column(name = "Name")
    private String name;

    @Column(name = "Description")
    private String description;

    @OneToOne
    @JoinColumn(name = "CourseId", nullable = false, unique = true)
    private Course course;
}
