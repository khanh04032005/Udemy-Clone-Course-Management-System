package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class UpdateTestRequest {
    private Integer testId;
    private Integer courseId;
    private String title;
    private String description;
    private Integer timeLimit;
    private Integer passScore;
    private Double weight;
}
