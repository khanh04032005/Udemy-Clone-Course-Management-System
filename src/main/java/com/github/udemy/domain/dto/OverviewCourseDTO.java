package com.github.udemy.domain.dto;

import lombok.Data;

import java.time.LocalDate;

@Data
public class OverviewCourseDTO {
    private Integer courseId;
    private String title;
    private String description;
    private String instructorName;
    private LocalDate publishedDate;
}
