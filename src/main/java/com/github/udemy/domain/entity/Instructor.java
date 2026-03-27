package com.github.udemy.domain.entity;

import jakarta.persistence.*;
import lombok.Data;
import lombok.EqualsAndHashCode;

@EqualsAndHashCode(callSuper = true)
@Entity
@Table(name = "Instructor")
@PrimaryKeyJoinColumn(name = "InstructorId")
public class Instructor extends User {
    @Column(nullable = false)
    private String expertise;

    private Double rating;
}