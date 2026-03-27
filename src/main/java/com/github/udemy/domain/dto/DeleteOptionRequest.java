package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class DeleteOptionRequest {
    private int optionId;
    private int instructorId;
}
