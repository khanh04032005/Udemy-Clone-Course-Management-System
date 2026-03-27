package com.github.udemy.domain.dto;

import lombok.Data;

import java.time.LocalDate;
import java.util.List;

@Data
public class DetailedCourseDTO {
    private Integer courseId;
    private String title;
    private String description;
    private String instructorName;
    private LocalDate publishedDate;
    private Integer forumId;
    private List<SectionDTO> sections;
    private List<TestOverviewDTO> tests;
}
