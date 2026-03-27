package com.github.udemy.domain.dto;

import lombok.Data;

import java.util.List;

@Data
public class SectionDTO {
    private Integer sectionNo;
    private String title;
    private List<LessonDTO> lessons;
}
