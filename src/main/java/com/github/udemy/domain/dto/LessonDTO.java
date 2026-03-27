package com.github.udemy.domain.dto;

import lombok.Data;

import java.util.List;

@Data
public class LessonDTO {
    private Integer lessonNo;
    private String title;
    private List<MaterialLinkDTO> materialLinks;
}
