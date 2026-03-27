package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class TakeTestDTO {
    private Integer studentId;
    private Integer testId;
    private Integer courseId;
    private Double grade;
}
