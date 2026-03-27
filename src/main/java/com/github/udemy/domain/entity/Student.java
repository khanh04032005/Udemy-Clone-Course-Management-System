package com.github.udemy.domain.entity;

import jakarta.persistence.*;
import lombok.Data;
import lombok.EqualsAndHashCode;

@EqualsAndHashCode(callSuper = true)
@Entity
@Data
@Table(name = "Student")
@PrimaryKeyJoinColumn(name = "StudentId")
public class Student extends User {
    private Integer totalCourses;
    private Integer totalCertificates;
}
