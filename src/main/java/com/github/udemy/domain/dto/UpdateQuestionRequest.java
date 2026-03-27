package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class UpdateQuestionRequest {
    private int questionId;
    private int instructorId;
    private String content;
}
