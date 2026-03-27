package com.github.udemy.domain.dto;

import lombok.Data;
import java.util.List;

@Data
public class QuestionDTO {
    private Integer questionId;
    private String content;
    private Integer courseId;
    private String courseTitle;
    private Integer instructorId;

    private List<OptionDTO> options;
}
