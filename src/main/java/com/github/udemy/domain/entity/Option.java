package com.github.udemy.domain.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
@Table(name = "[Option]")
public class Option {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "OptionId")
    private Integer optionId;

    @Column(name = "OptionText")
    private String content;

    @Column(name = "IsCorrect")
    private boolean isCorrect;

    @ManyToOne
    @JoinColumn(name = "QuestionId")
    private Question question;
}
