package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class CreateTestRequest {
    private Integer courseId;
    private String title;
    private String description;
    private Integer timeLimit;
    private Integer passScore;
    private Double weight;
}
