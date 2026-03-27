package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class DeleteTestQuestionRequest {
    private Integer testId;
    private Integer courseId;
    private Integer questionId;
}
