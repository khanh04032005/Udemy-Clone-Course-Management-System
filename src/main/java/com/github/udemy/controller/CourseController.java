package com.github.udemy.controller;

import com.github.udemy.domain.dto.*;
import com.github.udemy.service.CourseService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/courses")
@RequiredArgsConstructor
public class CourseController {

    private final CourseService courseService;

    @GetMapping
    public ResponseEntity<List<OverviewCourseDTO>> getAllCourses() {
        return ResponseEntity.ok(courseService.getAllCoursesOverview());
    }

    @GetMapping("/{courseId}")
    public ResponseEntity<OverviewCourseDTO> getCourseOverview(@PathVariable Integer courseId) {
        return ResponseEntity.ok(courseService.getCourseOverviewById(courseId));
    }

    @GetMapping("/{courseId}/details")
    public ResponseEntity<DetailedCourseDTO> getCourseDetails(@PathVariable Integer courseId) {
        return ResponseEntity.ok(courseService.getDetailedCourse(courseId));
    }

    @GetMapping("/user/{userId}")
    public ResponseEntity<List<OverviewCourseDTO>> getCoursesByUser(
            @PathVariable Integer userId,
            @RequestParam String role) {
        List<OverviewCourseDTO> courses = courseService.getCoursesOverviewByUserId(userId, role);
        return ResponseEntity.ok(courses);
    }
}
