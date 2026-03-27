package com.github.udemy.controller;

import java.util.List;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.github.udemy.domain.dto.CourseRatingResult;
import com.github.udemy.service.ReportService;

@RestController
@RequestMapping("/api")

public class ReportController {

    private final ReportService reportService;

    public ReportController(ReportService reportService) {
        this.reportService = reportService;
    }

    @GetMapping("/course-rating")
    public List<CourseRatingResult> getCourseRatingSummary(
            @RequestParam(defaultValue = "0") double minRating,
            @RequestParam(defaultValue = "0") int minEnrollments) {
        return reportService.courseRatingSummary(minRating, minEnrollments);
    }
}