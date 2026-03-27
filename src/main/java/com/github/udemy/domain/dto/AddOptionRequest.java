package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class AddOptionRequest {
    private int questionId;
    private int instructorId;
    private String content;
    private boolean isCorrect;
}
