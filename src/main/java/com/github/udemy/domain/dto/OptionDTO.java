package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class OptionDTO {
    private Integer optionId;
    private String content;
    private boolean isCorrect;
}
