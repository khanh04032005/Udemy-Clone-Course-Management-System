package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class DeleteQuestionRequest {
    private int questionId;
    private int instructorId;
}
