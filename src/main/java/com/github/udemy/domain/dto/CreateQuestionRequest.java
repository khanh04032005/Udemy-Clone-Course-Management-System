package com.github.udemy.domain.dto;

import lombok.Data;
import java.util.List;

@Data
public class CreateQuestionRequest {
    private int instructorId;
    private int courseId;
    private String content;
    private List<OptionDTO> options;
}
