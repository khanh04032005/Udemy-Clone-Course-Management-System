package com.github.udemy.domain.dto;

import lombok.Data;

import java.util.List;

@Data
public class TestDTO {
    private Integer testId;
    private Integer courseId;
    private String title;
    private String description;
    private Integer timeLimit;
    private Integer passScore;
    private Double weight;
    private List<Integer> questionIds;
}
