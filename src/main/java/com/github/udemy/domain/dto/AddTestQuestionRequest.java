package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class AddTestQuestionRequest {
    private Integer testId;
    private Integer courseId;
    private Integer questionId;
    private Integer instructorId;
}
