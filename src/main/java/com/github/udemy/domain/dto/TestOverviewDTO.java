package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class TestOverviewDTO {
    private Integer testId;
    private String title;
    private int timeLimit;
}
