package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class UpdateOptionRequest {
    private int optionId;
    private int instructorId;
    private String content;
    private boolean isCorrect;
}
