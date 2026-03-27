package com.github.udemy.controller;

import com.github.udemy.domain.dto.*;
import com.github.udemy.service.TestService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/tests")
public class TestController {

    private final TestService service;

    public TestController(TestService service) {
        this.service = service;
    }

    @PostMapping
    public ResponseEntity<?> createTest(@RequestBody CreateTestRequest request) {
        int testId = service.createTest(request);
        return ResponseEntity.ok(Map.of(
                "message", "Test created successfully",
                "testId", testId
        ));
    }

    @GetMapping
    public ResponseEntity<?> getTestsByCourse(@RequestParam Integer courseId) {
        return ResponseEntity.ok(service.getTestsByCourseId(courseId));
    }

    @GetMapping("/{testId}")
    public ResponseEntity<?> getTestById(@PathVariable Integer testId) {
        return ResponseEntity.ok(service.getTestById(testId));
    }

    @PutMapping("/{testId}")
    public ResponseEntity<?> updateTest(@PathVariable Integer testId,
                                        @RequestBody UpdateTestRequest request) {
        request.setTestId(testId);
        service.updateTest(request);
        return ResponseEntity.ok(Map.of("message", "Test updated successfully"));
    }

    @DeleteMapping("/{testId}")
    public ResponseEntity<?> deleteTest(@PathVariable Integer testId,
                                        @RequestParam Integer courseId) {
        service.deleteTest(testId, courseId);
        return ResponseEntity.ok(Map.of("message", "Test deleted successfully"));
    }
}
