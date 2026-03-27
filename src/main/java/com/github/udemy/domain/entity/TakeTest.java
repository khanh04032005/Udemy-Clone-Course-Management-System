package com.github.udemy.domain.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Table(name = "TakeTest")
@Data
public class TakeTest {
    @EmbeddedId
    private TakeTestKey id;

    @Column(name = "Grade")
    private Double grade;
}
